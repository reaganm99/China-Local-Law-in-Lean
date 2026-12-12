import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十二条（节选）　违反本条例规定，未经云冈石窟保护管理机构同意在景区内进行商业经营活动的，或者未按规定从事经营活动的，由云冈石窟保护管理机构责令改正；
责令事项核对
-/
def check_200a2db448db_42 : Rule := ⟨"违反本条例规定，未经云冈石窟保护管理机构同意在景区内进行商业经营活动的，或者未按规定从事经营活动的", "云冈石窟保护管理机构", "", .unmarked, "改正"⟩
theorem rule_200a2db448db_42 (e : Evidence) :
    review check_200a2db448db_42 e = .matched ↔ matched check_200a2db448db_42 e :=
  matched_iff check_200a2db448db_42 e
example : tests check_200a2db448db_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第二十条（节选）　违反本条例规定，自建房人未经批准或者违反规划自建房屋，严重影响村庄、乡镇规划的，由乡（镇）人民政府、街道办事处责令停止建设，
责令事项核对
-/
def check_ffef50bce652_20 : Rule := ⟨"违反本条例规定，自建房人未经批准或者违反规划自建房屋，严重影响村庄、乡镇规划的", "乡（镇）人民政府、街道办事处", "", .unmarked, "停止建设"⟩
theorem rule_ffef50bce652_20 (e : Evidence) :
    review check_ffef50bce652_20 e = .matched ↔ matched check_ffef50bce652_20 e :=
  matched_iff check_ffef50bce652_20 e
example : tests check_ffef50bce652_20 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十六条（节选）　违反本条例规定，未按照规划要求预留横向连通位置，或者未按照要求对横向连通位置进行衔接的，由市人民政府规划和自然资源主管部门责令停止建设；
责令事项核对
-/
def check_d8950c058a24_26 : Rule := ⟨"违反本条例规定，未按照规划要求预留横向连通位置，或者未按照要求对横向连通位置进行衔接的", "市人民政府规划和自然资源主管部门", "", .unmarked, "停止建设"⟩
theorem rule_d8950c058a24_26 (e : Evidence) :
    review check_d8950c058a24_26 e = .matched ↔ matched check_d8950c058a24_26 e :=
  matched_iff check_d8950c058a24_26 e
example : tests check_d8950c058a24_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第七十九条（节选）　违反本条例规定，未按照建设工程规划许可证的规定擅自变更建筑物使用性质的，由市、县城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_f61218c63b89_79 : Rule := ⟨"违反本条例规定，未按照建设工程规划许可证的规定擅自变更建筑物使用性质的", "市、县城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_f61218c63b89_79 (e : Evidence) :
    review check_f61218c63b89_79 e = .matched ↔ matched check_f61218c63b89_79 e :=
  matched_iff check_f61218c63b89_79 e
example : tests check_f61218c63b89_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十条（节选）　违反本条例规定，擅自变更规划的建筑物、构筑物外立面造型、色彩或者不按规划条件设置户外广告、店名牌匾、雕塑、夜景灯光、围墙、大门、建筑小品等环境艺术设施的，由市、县城乡规划主管部门责令限期改正；
限期指令核对
-/
def check_f61218c63b89_80 : Rule := ⟨"违反本条例规定，擅自变更规划的建筑物、构筑物外立面造型、色彩或者不按规划条件设置户外广告、店名牌匾、雕塑、夜景灯光、围墙、大门、建筑小品等环境艺术设施的", "市、县城乡规划主管部门", "", .deadline, "改正"⟩
theorem rule_f61218c63b89_80 (e : Evidence) :
    review check_f61218c63b89_80 e = .matched ↔ matched check_f61218c63b89_80 e :=
  matched_iff check_f61218c63b89_80 e
example : tests check_f61218c63b89_80 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十二条（节选）　违反本条例规定，在校园内从事商业性经营和商业广告活动的，由教育行政部门责令改正；
责令事项核对
-/
def check_ad8cd816021b_32 : Rule := ⟨"违反本条例规定，在校园内从事商业性经营和商业广告活动的", "教育行政部门", "", .unmarked, "改正"⟩
theorem rule_ad8cd816021b_32 (e : Evidence) :
    review check_ad8cd816021b_32 e = .matched ↔ matched check_ad8cd816021b_32 e :=
  matched_iff check_ad8cd816021b_32 e
example : tests check_ad8cd816021b_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第三十条（节选）　违反本条例规定，运行维护单位未履行日常巡查、维修和养护责任，造成海绵城市设施不能正常运行的，由市、县（区）人民政府城市管理部门责令限期改正，
限期指令核对
-/
def check_f1fbfd5b9a98_30 : Rule := ⟨"违反本条例规定，运行维护单位未履行日常巡查、维修和养护责任，造成海绵城市设施不能正常运行的", "市、县（区）人民政府城市管理部门", "", .deadline, "改正"⟩
theorem rule_f1fbfd5b9a98_30 (e : Evidence) :
    review check_f1fbfd5b9a98_30 e = .matched ↔ matched check_f1fbfd5b9a98_30 e :=
  matched_iff check_f1fbfd5b9a98_30 e
example : tests check_f1fbfd5b9a98_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十八条（节选）　违反本条例规定，破坏房屋承重结构、主体结构或在小区乱搭乱建的，由市、县区物业管理主管部门责令改正，
责令事项核对
-/
def check_e3545483c009_58 : Rule := ⟨"违反本条例规定，破坏房屋承重结构、主体结构或在小区乱搭乱建的", "市、县区物业管理主管部门", "", .unmarked, "改正"⟩
theorem rule_e3545483c009_58 (e : Evidence) :
    review check_e3545483c009_58 e = .matched ↔ matched check_e3545483c009_58 e :=
  matched_iff check_e3545483c009_58 e
example : tests check_e3545483c009_58 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
