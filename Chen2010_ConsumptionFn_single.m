function c=Chen2010_ConsumptionFn_single(aprime,hprime,a,h,z,kappaj,r,tau_p,theta,upsilon,phi,alpha,delta_k,delta_o,delta_r,agej,Jr,b,Tr)

single_0=single(0); single_1=single(1);

c=single_0;

% price of housing
p=(r+delta_r)/(single_1+r);
% wage
w=(single_1-alpha)*((r+delta_k)/alpha)^(alpha/(alpha-single_1));

% housing transactions costs
if hprime==h
    tau_hhprime=single_0;
else
    tau_hhprime=phi*h;
end

% earnings
earnings=w*kappaj*z;

%% Renter
if hprime==0
    % Budget constraint
    cspend=(single_1+r)*a+(single_1-tau_p)*earnings+(single_1-delta_o)*h-tau_hhprime+(agej>=Jr)*b+Tr-aprime-hprime; % -hprime=0, so Chen (2010) omits it, but I leave it here
    % cspend=c+p*d (consumption goods plus housing services)
    % Analytically, we can derive the split of cspend into c and p*d as
    c=cspend/(single_1+(p^(upsilon/(upsilon-single_1)))*((theta/(single_1-theta))^(single_1/(upsilon-single_1))));
    % d=(cspend-c)/p;
    %% Owner
elseif hprime>0
    % I don't get why Chen2010 sets Tr to only go to homeowners (unimportant comment)
    % Budget constraint
    c=(single_1+r)*a+(single_1-tau_p)*earnings+(single_1-delta_o)*h-tau_hhprime+(agej>=Jr)*b+Tr-aprime-hprime;
end
