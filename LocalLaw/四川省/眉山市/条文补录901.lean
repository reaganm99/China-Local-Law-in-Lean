import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三十条（节选）　市人民政府可以举办以三苏文化为主要内容的文化节庆活动。
主体许可行为
-/
def check_75ab04cb9e41_30 : Rule := ⟨.may, none, some "市人民政府", "举办以三苏文化为主要内容的文化节庆活动"⟩
theorem rule_75ab04cb9e41_30 (x : Request) :
    basis check_75ab04cb9e41_30 x = .allowed ↔ established check_75ab04cb9e41_30 x :=
  basis_iff check_75ab04cb9e41_30 x
example : tests check_75ab04cb9e41_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十条（节选）　公民、法人、其他组织认为地方性法规、政府规章和其他规范性文件存在违反法律、法规规定或者明显不适当情形的，有权依法提出书面审查建议。
条件权利行使
-/
def check_3d593e3ad18e_40 : Rule := ⟨.right, some "公民、法人、其他组织认为地方性法规、政府规章和其他规范性文件存在违反法律、法规规定或者明显不适当情形的", none, "依法提出书面审查建议"⟩
theorem rule_3d593e3ad18e_40 (x : Request) :
    basis check_3d593e3ad18e_40 x = .entitled ↔ established check_3d593e3ad18e_40 x :=
  basis_iff check_3d593e3ad18e_40 x
example : tests check_3d593e3ad18e_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十一条（节选）　村（居）民委员会可以聘任农村人居环境治理监督员。
主体许可行为
-/
def check_e94d9ca5beb4_21 : Rule := ⟨.may, none, some "村（居）民委员会", "聘任农村人居环境治理监督员"⟩
theorem rule_e94d9ca5beb4_21 (x : Request) :
    basis check_e94d9ca5beb4_21 x = .allowed ↔ established check_e94d9ca5beb4_21 x :=
  basis_iff check_e94d9ca5beb4_21 x
example : tests check_e94d9ca5beb4_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六十五条（节选）　逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_e94d9ca5beb4_65 : Rule := ⟨.may, some "逾期不改正的", none, "依法拆除"⟩
theorem rule_e94d9ca5beb4_65 (x : Request) :
    basis check_e94d9ca5beb4_65 x = .allowed ↔ established check_e94d9ca5beb4_65 x :=
  basis_iff check_e94d9ca5beb4_65 x
example : tests check_e94d9ca5beb4_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以就城乡建设与管理、环境保护和历史文化保护等方面的事项制定地方性法规。
主体许可行为
-/
def check_6fd0924362eb_7 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "就城乡建设与管理、环境保护和历史文化保护等方面的事项制定地方性法规"⟩
theorem rule_6fd0924362eb_7 (x : Request) :
    basis check_6fd0924362eb_7 x = .allowed ↔ established check_6fd0924362eb_7 x :=
  basis_iff check_6fd0924362eb_7 x
example : tests check_6fd0924362eb_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_6fd0924362eb_10 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_6fd0924362eb_10 (x : Request) :
    basis check_6fd0924362eb_10 x = .allowed ↔ established check_6fd0924362eb_10 x :=
  basis_iff check_6fd0924362eb_10 x
example : tests check_6fd0924362eb_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十八条（节选）　有关的专门委员会和常务委员会工作机构可以对报送备案的市人民政府发布的规章进行主动审查。
主体许可行为
-/
def check_6fd0924362eb_58 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作机构", "对报送备案的市人民政府发布的规章进行主动审查"⟩
theorem rule_6fd0924362eb_58 (x : Request) :
    basis check_6fd0924362eb_58 x = .allowed ↔ established check_6fd0924362eb_58 x :=
  basis_iff check_6fd0924362eb_58 x
example : tests check_6fd0924362eb_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十九条（节选）　市人民代表大会各专门委员会、常务委员会工作机构在审查、研究中认为市人民政府发布的规章同宪法、法律、法规相抵触的，可以向制定机关提出书面审查意见、研究意见；
条件许可行为
-/
def check_6fd0924362eb_59 : Rule := ⟨.may, some "市人民代表大会各专门委员会、常务委员会工作机构在审查、研究中认为市人民政府发布的规章同宪法、法律、法规相抵触的", none, "向制定机关提出书面审查意见、研究意见"⟩
theorem rule_6fd0924362eb_59 (x : Request) :
    basis check_6fd0924362eb_59 x = .allowed ↔ established check_6fd0924362eb_59 x :=
  basis_iff check_6fd0924362eb_59 x
example : tests check_6fd0924362eb_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第六十四条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_6fd0924362eb_64 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_6fd0924362eb_64 (x : Request) :
    basis check_6fd0924362eb_64 x = .allowed ↔ established check_6fd0924362eb_64 x :=
  basis_iff check_6fd0924362eb_64 x
example : tests check_6fd0924362eb_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十四条（节选）　擅自破坏查封施工现场继续抢建的，可以对抢建部分予以拆除。
条件许可行为
-/
def check_adfa622165bf_64 : Rule := ⟨.may, some "擅自破坏查封施工现场继续抢建的", none, "对抢建部分予以拆除"⟩
theorem rule_adfa622165bf_64 (x : Request) :
    basis check_adfa622165bf_64 x = .allowed ↔ established check_adfa622165bf_64 x :=
  basis_iff check_adfa622165bf_64 x
example : tests check_adfa622165bf_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十二条（节选）　相关行政机关可以依法委托符合法定条件的组织行使相关执法权。
主体许可行为
-/
def check_97d3876da6a5_52 : Rule := ⟨.may, none, some "相关行政机关", "依法委托符合法定条件的组织行使相关执法权"⟩
theorem rule_97d3876da6a5_52 (x : Request) :
    basis check_97d3876da6a5_52 x = .allowed ↔ established check_97d3876da6a5_52 x :=
  basis_iff check_97d3876da6a5_52 x
example : tests check_97d3876da6a5_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十五条（节选）　市容和环境卫生执法需要实施鉴定、检验、检测的，市容环境卫生行政主管部门可以依法组织鉴定、检验、检测或者委托具有资质的第三方机构实施。
条件许可行为
-/
def check_97d3876da6a5_55 : Rule := ⟨.may, some "市容和环境卫生执法需要实施鉴定、检验、检测的", some "市容环境卫生行政主管部门", "依法组织鉴定、检验、检测或者委托具有资质的第三方机构实施"⟩
theorem rule_97d3876da6a5_55 (x : Request) :
    basis check_97d3876da6a5_55 x = .allowed ↔ established check_97d3876da6a5_55 x :=
  basis_iff check_97d3876da6a5_55 x
example : tests check_97d3876da6a5_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十七条（节选）　业主违反约定逾期不支付物业服务费的，物业服务人及业主委员会可以通过上门催交、限期催交等方式催告其在合理期限内支付；
条件许可行为
-/
def check_f8d46ccd85fa_47 : Rule := ⟨.may, some "业主违反约定逾期不支付物业服务费的", some "物业服务人及业主委员会", "通过上门催交、限期催交等方式催告其在合理期限内支付"⟩
theorem rule_f8d46ccd85fa_47 (x : Request) :
    basis check_f8d46ccd85fa_47 x = .allowed ↔ established check_f8d46ccd85fa_47 x :=
  basis_iff check_f8d46ccd85fa_47 x
example : tests check_f8d46ccd85fa_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
