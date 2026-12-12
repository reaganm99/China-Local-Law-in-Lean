import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第三十九条（节选）　违反本条例第二十三条第三项规定，未及时清除犬只排泄的粪便的，由环境卫生主管部门责令改正，
责令事项核对
-/
def check_16ad97ea7912_39 : Rule := ⟨"违反本条例第二十三条第三项规定，未及时清除犬只排泄的粪便的", "环境卫生主管部门", "", .unmarked, "改正"⟩
theorem rule_16ad97ea7912_39 (e : Evidence) :
    review check_16ad97ea7912_39 e = .matched ↔ matched check_16ad97ea7912_39 e :=
  matched_iff check_16ad97ea7912_39 e
example : tests check_16ad97ea7912_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第二十条（节选）　违反本条例规定，设有食堂的单位未制定或者未实施制止餐饮浪费措施的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_67362e82c276_20 : Rule := ⟨"违反本条例规定，设有食堂的单位未制定或者未实施制止餐饮浪费措施的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_67362e82c276_20 (e : Evidence) :
    review check_67362e82c276_20 e = .matched ↔ matched check_67362e82c276_20 e :=
  matched_iff check_67362e82c276_20 e
example : tests check_67362e82c276_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
