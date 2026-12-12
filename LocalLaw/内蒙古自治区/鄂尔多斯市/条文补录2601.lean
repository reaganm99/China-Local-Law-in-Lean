import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二十八条（节选）　开发建设单位未按照规划配套建设中小学校、幼儿园的，由市、旗区人民政府有关部门责令停止建设；
责令事项核对
-/
def check_b76a7efce8a9_28 : Rule := ⟨"开发建设单位未按照规划配套建设中小学校、幼儿园的", "市、旗区人民政府有关部门", "", .unmarked, "停止建设"⟩
theorem rule_b76a7efce8a9_28 (e : Evidence) :
    review check_b76a7efce8a9_28 e = .matched ↔ matched check_b76a7efce8a9_28 e :=
  matched_iff check_b76a7efce8a9_28 e
example : tests check_b76a7efce8a9_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十九条（节选）　违反本条例第八条第三款规定，未经法定程序擅自改变养老服务设施用地用途的，由旗区人民政府有关主管部门责令停止建设；
责令事项核对
-/
def check_9f28d338bd12_59 : Rule := ⟨"违反本条例第八条第三款规定，未经法定程序擅自改变养老服务设施用地用途的", "旗区人民政府有关主管部门", "", .unmarked, "停止建设"⟩
theorem rule_9f28d338bd12_59 (e : Evidence) :
    review check_9f28d338bd12_59 e = .matched ↔ matched check_9f28d338bd12_59 e :=
  matched_iff check_9f28d338bd12_59 e
example : tests check_9f28d338bd12_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第四十二条（节选）　违反本条例第十四条第四项规定，堵塞他人车库，占用他人停车位的，由城市管理综合执法部门责令改正；
责令事项核对
-/
def check_23258f84f155_42 : Rule := ⟨"违反本条例第十四条第四项规定，堵塞他人车库，占用他人停车位的", "城市管理综合执法部门", "", .unmarked, "改正"⟩
theorem rule_23258f84f155_42 (e : Evidence) :
    review check_23258f84f155_42 e = .matched ↔ matched check_23258f84f155_42 e :=
  matched_iff check_23258f84f155_42 e
example : tests check_23258f84f155_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第五十条（节选）　违反本条例第二十二条规定，电梯维护保养单位未履行相关义务的，由市、旗区人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_7071c553e9c2_50 : Rule := ⟨"违反本条例第二十二条规定，电梯维护保养单位未履行相关义务的", "市、旗区人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_7071c553e9c2_50 (e : Evidence) :
    review check_7071c553e9c2_50 e = .matched ↔ matched check_7071c553e9c2_50 e :=
  matched_iff check_7071c553e9c2_50 e
example : tests check_7071c553e9c2_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四十四条（节选）　违反本条例第二十五条第一项规定，采矿权人未按照规定对占用或者挖掘区域进行表层土剥离的，由市、旗区人民政府自然资源主管部门责令限期改正；
限期指令核对
-/
def check_4a2dd4f781f3_44 : Rule := ⟨"违反本条例第二十五条第一项规定，采矿权人未按照规定对占用或者挖掘区域进行表层土剥离的", "市、旗区人民政府自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_4a2dd4f781f3_44 (e : Evidence) :
    review check_4a2dd4f781f3_44 e = .matched ↔ matched check_4a2dd4f781f3_44 e :=
  matched_iff check_4a2dd4f781f3_44 e
example : tests check_4a2dd4f781f3_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
