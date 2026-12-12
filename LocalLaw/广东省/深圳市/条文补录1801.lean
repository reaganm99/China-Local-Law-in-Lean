import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十七条（节选）　生产经营单位、公共场所的管理责任单位，应当结合各自的实际情况，开展必要的应急演练。
结合特定情况办理
-/
def check_622b7411ad0a_47 : Rule := ⟨"生产经营单位、公共场所的管理责任单位，", .consider, "结合各自的实际情况", "开展必要的应急演练"⟩
theorem rule_622b7411ad0a_47 (e : Evidence) :
    review check_622b7411ad0a_47 e = .missing ↔ gap check_622b7411ad0a_47 e :=
  gap_iff check_622b7411ad0a_47 e
example : tests check_622b7411ad0a_47 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第九条（节选）　行政机关、人民法院、人民检察院以及其他有关企事业单位、社会团体、组织和个人应当按照法律、法规和国家有关规定，协助做好法律援助工作。
依明示要求办理
-/
def check_f5ff2b8418a7_9 : Rule := ⟨"行政机关、人民法院、人民检察院以及其他有关企事业单位、社会团体、组织和个人", .instruction, "按照法律、法规和国家有关规定", "协助做好法律援助工作"⟩
theorem rule_f5ff2b8418a7_9 (e : Evidence) :
    review check_f5ff2b8418a7_9 e = .missing ↔ gap check_f5ff2b8418a7_9 e :=
  gap_iff check_f5ff2b8418a7_9 e
example : tests check_f5ff2b8418a7_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二十六条（节选）　市、区人民政府应当按照有关技术标准、规范，统筹组织建设与生活垃圾分类管理相适应的集中转运、处理设施。
依明示要求办理
-/
def check_c9757f2a337c_26 : Rule := ⟨"市、区人民政府", .instruction, "按照有关技术标准、规范", "统筹组织建设与生活垃圾分类管理相适应的集中转运、处理设施"⟩
theorem rule_c9757f2a337c_26 (e : Evidence) :
    review check_c9757f2a337c_26 e = .missing ↔ gap check_c9757f2a337c_26 e :=
  gap_iff check_c9757f2a337c_26 e
example : tests check_c9757f2a337c_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四条（节选）　市人民政府应当结合本市水资源实际情况，保护并合理开发、利用水资源；
结合特定情况办理
-/
def check_cbe905faf8ac_4 : Rule := ⟨"市人民政府", .consider, "结合本市水资源实际情况", "保护并合理开发、利用水资源"⟩
theorem rule_cbe905faf8ac_4 (e : Evidence) :
    review check_cbe905faf8ac_4 e = .missing ↔ gap check_cbe905faf8ac_4 e :=
  gap_iff check_cbe905faf8ac_4 e
example : tests check_cbe905faf8ac_4 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
