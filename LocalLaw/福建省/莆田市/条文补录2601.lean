import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十条（节选）　违反本条例第二十七条第二款规定，擅自改变经规划确定的环卫设施建设用地用途的，由县级以上地方人民政府有关部门责令限期改正，
限期指令核对
-/
def check_eed03bb2e2ef_40 : Rule := ⟨"违反本条例第二十七条第二款规定，擅自改变经规划确定的环卫设施建设用地用途的", "县级以上地方人民政府有关部门", "", .deadline, "改正"⟩
theorem rule_eed03bb2e2ef_40 (e : Evidence) :
    review check_eed03bb2e2ef_40 e = .matched ↔ matched check_eed03bb2e2ef_40 e :=
  matched_iff check_eed03bb2e2ef_40 e
example : tests check_eed03bb2e2ef_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二十九条（节选）　违反本条例第十五条第四款规定，建设单位未在建设项目所在地的显著位置设立告示牌公示园林绿地平面图或者公示的园林绿地平面图不符合要求的，由园林绿化主管部门责令限期改正；
限期指令核对
-/
def check_11ff289ebeb2_29 : Rule := ⟨"违反本条例第十五条第四款规定，建设单位未在建设项目所在地的显著位置设立告示牌公示园林绿地平面图或者公示的园林绿地平面图不符合要求的", "园林绿化主管部门", "", .deadline, "改正"⟩
theorem rule_11ff289ebeb2_29 (e : Evidence) :
    review check_11ff289ebeb2_29 e = .matched ↔ matched check_11ff289ebeb2_29 e :=
  matched_iff check_11ff289ebeb2_29 e
example : tests check_11ff289ebeb2_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第三十一条（节选）　违反本条例第二十条规定，擅自占用或者超出批准的位置、面积和期限占用园林绿地的，由城市管理主管部门责令限期改正，
限期指令核对
-/
def check_11ff289ebeb2_31 : Rule := ⟨"违反本条例第二十条规定，擅自占用或者超出批准的位置、面积和期限占用园林绿地的", "城市管理主管部门", "", .deadline, "改正"⟩
theorem rule_11ff289ebeb2_31 (e : Evidence) :
    review check_11ff289ebeb2_31 e = .matched ↔ matched check_11ff289ebeb2_31 e :=
  matched_iff check_11ff289ebeb2_31 e
example : tests check_11ff289ebeb2_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第二十条（节选）　擅自使用其他莆仙戏演出院团名称或者与其近似名称，构成不正当竞争行为的，由市场监督管理部门责令停止违法行为，
责令事项核对
-/
def check_17ec0f94fb37_20 : Rule := ⟨"擅自使用其他莆仙戏演出院团名称或者与其近似名称，构成不正当竞争行为的", "市场监督管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_17ec0f94fb37_20 (e : Evidence) :
    review check_17ec0f94fb37_20 e = .matched ↔ matched check_17ec0f94fb37_20 e :=
  matched_iff check_17ec0f94fb37_20 e
example : tests check_17ec0f94fb37_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
