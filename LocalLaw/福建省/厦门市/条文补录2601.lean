import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第五十九条（节选）　违反本条例第三十八条规定，未在施工现场设立建设工程规划许可公告牌，对外公示建设工程规划许可证以及建设工程设计方案总平面图的，由城市管理行政执法部门责令限期改正；
限期指令核对
-/
def check_480b70ef33e5_59 : Rule := ⟨"违反本条例第三十八条规定，未在施工现场设立建设工程规划许可公告牌，对外公示建设工程规划许可证以及建设工程设计方案总平面图的", "城市管理行政执法部门", "", .deadline, "改正"⟩
theorem rule_480b70ef33e5_59 (e : Evidence) :
    review check_480b70ef33e5_59 e = .matched ↔ matched check_480b70ef33e5_59 e :=
  matched_iff check_480b70ef33e5_59 e
example : tests check_480b70ef33e5_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第六十一条（节选）　违反本条例规定，建设单位未按照临时建设工程规划许可证进行建设的，由城市管理行政执法部门责令限期改正；
限期指令核对
-/
def check_480b70ef33e5_61 : Rule := ⟨"违反本条例规定，建设单位未按照临时建设工程规划许可证进行建设的", "城市管理行政执法部门", "", .deadline, "改正"⟩
theorem rule_480b70ef33e5_61 (e : Evidence) :
    review check_480b70ef33e5_61 e = .matched ↔ matched check_480b70ef33e5_61 e :=
  matched_iff check_480b70ef33e5_61 e
example : tests check_480b70ef33e5_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第四十二条（节选）　物业服务企业违反本规定第二十六条第一款规定，拒不退出物业管理区域的，由区建设行政主管部门责令限期改正；
限期指令核对
-/
def check_19c266686d9d_42 : Rule := ⟨"物业服务企业违反本规定第二十六条第一款规定，拒不退出物业管理区域的", "区建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_19c266686d9d_42 (e : Evidence) :
    review check_19c266686d9d_42 e = .matched ↔ matched check_19c266686d9d_42 e :=
  matched_iff check_19c266686d9d_42 e
example : tests check_19c266686d9d_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
