import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十八条（节选）　违反本条例第三十八条第二款规定，拒不执行免费或者优惠开放规定的，由市场监督管理部门责令改正。
责令事项核对
-/
def check_b96a6069c042_48 : Rule := ⟨"违反本条例第三十八条第二款规定，拒不执行免费或者优惠开放规定的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_b96a6069c042_48 (e : Evidence) :
    review check_b96a6069c042_48 e = .matched ↔ matched check_b96a6069c042_48 e :=
  matched_iff check_b96a6069c042_48 e
example : tests check_b96a6069c042_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十九条（节选）　违反本条例第四十五条第一款规定，未正确使用质量等级标识的，或者未按照相应的等级标准提供服务的，由旅游主管部门责令改正，
责令事项核对
-/
def check_b96a6069c042_49 : Rule := ⟨"违反本条例第四十五条第一款规定，未正确使用质量等级标识的，或者未按照相应的等级标准提供服务的", "旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_b96a6069c042_49 (e : Evidence) :
    review check_b96a6069c042_49 e = .matched ↔ matched check_b96a6069c042_49 e :=
  matched_iff check_b96a6069c042_49 e
example : tests check_b96a6069c042_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十四条（节选）　违反本条例第二十九条规定，擅自废除原有防洪围堤的，由市、县（市）人民政府责令停止违法行为，
责令事项核对
-/
def check_dbd6dfd775c8_34 : Rule := ⟨"违反本条例第二十九条规定，擅自废除原有防洪围堤的", "市、县（市）人民政府", "", .unmarked, "停止违法行为"⟩
theorem rule_dbd6dfd775c8_34 (e : Evidence) :
    review check_dbd6dfd775c8_34 e = .matched ↔ matched check_dbd6dfd775c8_34 e :=
  matched_iff check_dbd6dfd775c8_34 e
example : tests check_dbd6dfd775c8_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十三条（节选）　依照本条例规定为老年人提供优待服务的单位，不落实对老年人的优待服务，不公示优待服务内容的，由其主管部门责令改正；
责令事项核对
-/
def check_cf29c02bb1a5_43 : Rule := ⟨"依照本条例规定为老年人提供优待服务的单位，不落实对老年人的优待服务，不公示优待服务内容的", "其主管部门", "", .unmarked, "改正"⟩
theorem rule_cf29c02bb1a5_43 (e : Evidence) :
    review check_cf29c02bb1a5_43 e = .matched ↔ matched check_cf29c02bb1a5_43 e :=
  matched_iff check_cf29c02bb1a5_43 e
example : tests check_cf29c02bb1a5_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
