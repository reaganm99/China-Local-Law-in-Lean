import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十九条（节选）　需要修改的，按照原审批程序报送审批。
明列依据与办理记录核对
-/
def check_1b54e1fab548_19 : Rule :=
  ⟨"需要修改的，", .record, .process, "按照原审批程序", "报送审批"⟩
theorem rule_1b54e1fab548_19 (e : Evidence) :
    review check_1b54e1fab548_19 e = .matched ↔ confirmed check_1b54e1fab548_19 e :=
  matched_iff check_1b54e1fab548_19 e
example : tests check_1b54e1fab548_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三十条（节选）　城市公共供水价格按照价格主管部门批准的标准执行。
明列依据与办理记录核对
-/
def check_76fc65901529_30 : Rule :=
  ⟨"城市公共供水价格", .record, .standard, "按照价格主管部门批准的标准", "执行"⟩
theorem rule_76fc65901529_30 (e : Evidence) :
    review check_76fc65901529_30 e = .matched ↔ confirmed check_76fc65901529_30 e :=
  matched_iff check_76fc65901529_30 e
example : tests check_76fc65901529_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十五条（节选）　工程施工工地或者临时搭建用房的单位，应当根据需要设置符合要求的生活垃圾容器和粪便容器。
实际情况和需要核对
-/
def check_839286ba6fc9_35 : Rule :=
  ⟨"工程施工工地或者临时搭建用房的单位，", .duty, .need, "根据需要", "设置符合要求的生活垃圾容器和粪便容器"⟩
theorem rule_839286ba6fc9_35 (e : Evidence) :
    review check_839286ba6fc9_35 e = .matched ↔ confirmed check_839286ba6fc9_35 e :=
  matched_iff check_839286ba6fc9_35 e
example : tests check_839286ba6fc9_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第十七条（节选）　建设、勘察、设计、施工、监理等单位及其项目负责人按照国家法律法规和有关规定，对建设工程质量和安全负责，
明列依据与办理记录核对
-/
def check_dd59a274bea0_17 : Rule :=
  ⟨"建设、勘察、设计、施工、监理等单位及其项目负责人", .record, .rule, "按照国家法律法规和有关规定", "对建设工程质量和安全负责"⟩
theorem rule_dd59a274bea0_17 (e : Evidence) :
    review check_dd59a274bea0_17 e = .matched ↔ confirmed check_dd59a274bea0_17 e :=
  matched_iff check_dd59a274bea0_17 e
example : tests check_dd59a274bea0_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十八条（节选）　职业学校和职业培训机构开展失业人员再就业创业培训和农村劳动力转移培训的，劳动、农业行政部门按规定给予培训补贴。
明列依据与办理记录核对
-/
def check_d4e08f31507b_38 : Rule :=
  ⟨"职业学校和职业培训机构开展失业人员再就业创业培训和农村劳动力转移培训的，劳动、农业行政部门", .record, .rule, "按规定", "给予培训补贴"⟩
theorem rule_d4e08f31507b_38 (e : Evidence) :
    review check_d4e08f31507b_38 e = .matched ↔ confirmed check_d4e08f31507b_38 e :=
  matched_iff check_d4e08f31507b_38 e
example : tests check_d4e08f31507b_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
