import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十七条（节选）　建立并实施质量守信激励和失信惩戒制度，对守信主体按照有关规定予以激励，
明列依据与办理记录核对
-/
def check_59c390957df4_27 : Rule :=
  ⟨"建立并实施质量守信激励和失信惩戒制度，对守信主体", .record, .rule, "按照有关规定", "予以激励"⟩
theorem rule_59c390957df4_27 (e : Evidence) :
    review check_59c390957df4_27 e = .matched ↔ confirmed check_59c390957df4_27 e :=
  matched_iff check_59c390957df4_27 e
example : tests check_59c390957df4_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十一条（节选）　并联审批的事项及审批流程，按照市人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_0e9bc235eedd_11 : Rule :=
  ⟨"并联审批的事项及审批流程，", .record, .rule, "按照市人民政府有关规定", "执行"⟩
theorem rule_0e9bc235eedd_11 (e : Evidence) :
    review check_0e9bc235eedd_11 e = .matched ↔ confirmed check_0e9bc235eedd_11 e :=
  matched_iff check_0e9bc235eedd_11 e
example : tests check_0e9bc235eedd_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十五条（节选）　地名命名、更名应当根据实际情况，采取现场勘察、公开征集、专家咨询、论证会或者听证会等形式，
实际情况和需要核对
-/
def check_d817c29c4d9b_15 : Rule :=
  ⟨"地名命名、更名", .duty, .circumstance, "根据实际情况", "采取现场勘察、公开征集、专家咨询、论证会或者听证会等形式"⟩
theorem rule_d817c29c4d9b_15 (e : Evidence) :
    review check_d817c29c4d9b_15 e = .matched ↔ confirmed check_d817c29c4d9b_15 e :=
  matched_iff check_d817c29c4d9b_15 e
example : tests check_d817c29c4d9b_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第三十一条（节选）　城市规划区内农民住房的规划建设管理，按照市人民政府的有关规定办理。
明列依据与办理记录核对
-/
def check_52f23aa4c87d_31 : Rule :=
  ⟨"城市规划区内农民住房的规划建设管理，", .record, .rule, "按照市人民政府的有关规定", "办理"⟩
theorem rule_52f23aa4c87d_31 (e : Evidence) :
    review check_52f23aa4c87d_31 e = .matched ↔ confirmed check_52f23aa4c87d_31 e :=
  matched_iff check_52f23aa4c87d_31 e
example : tests check_52f23aa4c87d_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十一条（节选）　热费标准由市价格行政主管部门依照规定实行分类定价。
明列依据与办理记录核对
-/
def check_3915041743a0_21 : Rule :=
  ⟨"热费标准由市价格行政主管部门", .record, .rule, "依照规定", "实行分类定价"⟩
theorem rule_3915041743a0_21 (e : Evidence) :
    review check_3915041743a0_21 e = .matched ↔ confirmed check_3915041743a0_21 e :=
  matched_iff check_3915041743a0_21 e
example : tests check_3915041743a0_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十六条（节选）　学前教育机构按照中小学校标准缴纳燃气、水、电和物业服务等费用。
明列依据与办理记录核对
-/
def check_ce006ee71984_26 : Rule :=
  ⟨"学前教育机构", .record, .standard, "按照中小学校标准", "缴纳燃气、水、电和物业服务等费用"⟩
theorem rule_ce006ee71984_26 (e : Evidence) :
    review check_ce006ee71984_26 e = .matched ↔ confirmed check_ce006ee71984_26 e :=
  matched_iff check_ce006ee71984_26 e
example : tests check_ce006ee71984_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第九条（节选）　对在淮南牛肉汤产业发展工作中做出突出贡献的组织和个人，市和县、区人民政府及其有关部门按照规定给予奖励。
明列依据与办理记录核对
-/
def check_ee3e9f77467a_9 : Rule :=
  ⟨"对在淮南牛肉汤产业发展工作中做出突出贡献的组织和个人，市和县、区人民政府及其有关部门", .record, .rule, "按照规定", "给予奖励"⟩
theorem rule_ee3e9f77467a_9 (e : Evidence) :
    review check_ee3e9f77467a_9 e = .matched ↔ confirmed check_ee3e9f77467a_9 e :=
  matched_iff check_ee3e9f77467a_9 e
example : tests check_ee3e9f77467a_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
