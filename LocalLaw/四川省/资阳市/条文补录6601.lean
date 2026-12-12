import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十七条（节选）　立法计划需要调整的，由市人民代表大会有关专门委员会或者常务委员会工作机构提出调整意见报主任会议决定，
机关承办候选逐项核对
-/
def check_463c8cd5aa99_27 : Rule :=
  ⟨"立法计划需要调整的，", "市人民代表大会有关专门委员会", "常务委员会工作机构", "提出调整意见报主任会议决定"⟩
theorem rule_463c8cd5aa99_27 (e : Evidence) :
    review check_463c8cd5aa99_27 e = .found ↔ (e check_463c8cd5aa99_27).applicable = .yes ∧
      (documented check_463c8cd5aa99_27 e check_463c8cd5aa99_27.first ∨ documented check_463c8cd5aa99_27 e check_463c8cd5aa99_27.second) :=
  found_iff check_463c8cd5aa99_27 e
example : tests check_463c8cd5aa99_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十一条（节选）　没有物业服务人的，由住宅小区所在地的乡（镇）人民政府或者街道办事处确定管理责任人。
机关承办候选逐项核对
-/
def check_5652cb56fbaf_11 : Rule :=
  ⟨"没有物业服务人的，", "住宅小区所在地的乡（镇）人民政府", "街道办事处", "确定管理责任人"⟩
theorem rule_5652cb56fbaf_11 (e : Evidence) :
    review check_5652cb56fbaf_11 e = .found ↔ (e check_5652cb56fbaf_11).applicable = .yes ∧
      (documented check_5652cb56fbaf_11 e check_5652cb56fbaf_11.first ∨ documented check_5652cb56fbaf_11 e check_5652cb56fbaf_11.second) :=
  found_iff check_5652cb56fbaf_11 e
example : tests check_5652cb56fbaf_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
