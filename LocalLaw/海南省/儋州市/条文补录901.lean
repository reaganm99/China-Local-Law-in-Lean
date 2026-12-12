import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十六条（节选）　其他国家机关、社会团体、企业事业组织和公民可以向有地方性法规议案权的机关、市人大常委会有关工作机构提出地方性法规草案建议稿。
主体许可行为
-/
def check_739ad2d3b121_16 : Rule := ⟨.may, none, some "其他国家机关、社会团体、企业事业组织和公民", "向有地方性法规议案权的机关、市人大常委会有关工作机构提出地方性法规草案建议稿"⟩
theorem rule_739ad2d3b121_16 (x : Request) :
    basis check_739ad2d3b121_16 x = .allowed ↔ established check_739ad2d3b121_16 x :=
  basis_iff check_739ad2d3b121_16 x
example : tests check_739ad2d3b121_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十三条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究修改的，可以建议提案人修改完善后再向市人大常委会提出。
条件许可行为
-/
def check_739ad2d3b121_33 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究修改的", none, "建议提案人修改完善后再向市人大常委会提出"⟩
theorem rule_739ad2d3b121_33 (x : Request) :
    basis check_739ad2d3b121_33 x = .allowed ↔ established check_739ad2d3b121_33 x :=
  basis_iff check_739ad2d3b121_33 x
example : tests check_739ad2d3b121_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市人民法院、市人民检察院、市人大专门委员会可以向市人大常委会提出地方性法规解释要求。
主体许可行为
-/
def check_739ad2d3b121_53 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市人民法院、市人民检察院、市人大专门委员会", "向市人大常委会提出地方性法规解释要求"⟩
theorem rule_739ad2d3b121_53 (x : Request) :
    basis check_739ad2d3b121_53 x = .allowed ↔ established check_739ad2d3b121_53 x :=
  basis_iff check_739ad2d3b121_53 x
example : tests check_739ad2d3b121_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第六十条（节选）　有关专门委员会、常委会工作机构可以组织对有关地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_739ad2d3b121_60 : Rule := ⟨.may, none, some "有关专门委员会、常委会工作机构", "组织对有关地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_739ad2d3b121_60 (x : Request) :
    basis check_739ad2d3b121_60 x = .allowed ↔ established check_739ad2d3b121_60 x :=
  basis_iff check_739ad2d3b121_60 x
example : tests check_739ad2d3b121_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十四条（节选）　市人民政府可以依法从规划管控、产权激励、资源利用等方面予以支持。
主体许可行为
-/
def check_8287cffa24ff_14 : Rule := ⟨.may, none, some "市人民政府", "依法从规划管控、产权激励、资源利用等方面予以支持"⟩
theorem rule_8287cffa24ff_14 (x : Request) :
    basis check_8287cffa24ff_14 x = .allowed ↔ established check_8287cffa24ff_14 x :=
  basis_iff check_8287cffa24ff_14 x
example : tests check_8287cffa24ff_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
