import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十一条（节选）　符合本条例第二十条规定又确有必要的建设项目，由建设单位依照有关规定办理审批手续。
按明文援引核对办理
-/
def check_7adbee12c46d_21 : Rule :=
  ⟨"符合本条例第二十条规定又确有必要的建设项目，由建设单位", "依照", "有关规定", "办理审批手续", .direct⟩
theorem rule_7adbee12c46d_21 (e : Evidence) :
    review check_7adbee12c46d_21 e = success check_7adbee12c46d_21.mode ↔
    e.scope check_7adbee12c46d_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7adbee12c46d_21.authority = .yes ∧ e.version check_7adbee12c46d_21.authority = .yes ∧
    route check_7adbee12c46d_21 e = .yes ∧ e.performed check_7adbee12c46d_21.act = .yes ∧
    e.conformity check_7adbee12c46d_21.authority check_7adbee12c46d_21.act = .yes :=
  success_iff check_7adbee12c46d_21 e
example : tests check_7adbee12c46d_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第四十三条（节选）　十堰经济技术开发区管理委员会、武当山旅游经济特区管理委员会按照有关法律法规和本条例的规定，对辖区内的户外广告和招牌设置工作实施监督管理。
按明文援引核对办理
-/
def check_cc817380cd62_43 : Rule :=
  ⟨"十堰经济技术开发区管理委员会、武当山旅游经济特区管理委员会", "按照", "有关法律法规和本条例的规定", "对辖区内的户外广告和招牌设置工作实施监督管理", .direct⟩
theorem rule_cc817380cd62_43 (e : Evidence) :
    review check_cc817380cd62_43 e = success check_cc817380cd62_43.mode ↔
    e.scope check_cc817380cd62_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cc817380cd62_43.authority = .yes ∧ e.version check_cc817380cd62_43.authority = .yes ∧
    route check_cc817380cd62_43 e = .yes ∧ e.performed check_cc817380cd62_43.act = .yes ∧
    e.conformity check_cc817380cd62_43.authority check_cc817380cd62_43.act = .yes :=
  success_iff check_cc817380cd62_43 e
example : tests check_cc817380cd62_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第六十一条（节选）　十堰经济技术开发区、武当山旅游经济特区管委会按照本条例的规定，在辖区内履行县级人民政府生态文明建设的职责。
按明文援引核对办理
-/
def check_c55f873407d4_61 : Rule :=
  ⟨"十堰经济技术开发区、武当山旅游经济特区管委会", "按照", "本条例的规定", "在辖区内履行县级人民政府生态文明建设的职责", .direct⟩
theorem rule_c55f873407d4_61 (e : Evidence) :
    review check_c55f873407d4_61 e = success check_c55f873407d4_61.mode ↔
    e.scope check_c55f873407d4_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c55f873407d4_61.authority = .yes ∧ e.version check_c55f873407d4_61.authority = .yes ∧
    route check_c55f873407d4_61 e = .yes ∧ e.performed check_c55f873407d4_61.act = .yes ∧
    e.conformity check_c55f873407d4_61.authority check_c55f873407d4_61.act = .yes :=
  success_iff check_c55f873407d4_61 e
example : tests check_c55f873407d4_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
