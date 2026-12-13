import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十七条（节选）　石佛寺历史文化名村的保护，按照有关法律法规和本条例的规定执行。
明列依据与办理记录核对
-/
def check_cdd50cb917f6_27 : Rule :=
  ⟨"石佛寺历史文化名村的保护，", .record, .rule, "按照有关法律法规和本条例的规定", "执行"⟩
theorem rule_cdd50cb917f6_27 (e : Evidence) :
    review check_cdd50cb917f6_27 e = .matched ↔ confirmed check_cdd50cb917f6_27 e :=
  matched_iff check_cdd50cb917f6_27 e
example : tests check_cdd50cb917f6_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第八条（节选）　从事再生资源回收利用的经营者，应当按照统计法律、法规的有关规定，向再生资源管理机构报送再生资源回收利用统计报表。
明列依据与办理记录核对
-/
def check_66861cdfde92_8 : Rule :=
  ⟨"从事再生资源回收利用的经营者，", .duty, .rule, "按照统计法律、法规的有关规定", "向再生资源管理机构报送再生资源回收利用统计报表"⟩
theorem rule_66861cdfde92_8 (e : Evidence) :
    review check_66861cdfde92_8 e = .matched ↔ confirmed check_66861cdfde92_8 e :=
  matched_iff check_66861cdfde92_8 e
example : tests check_66861cdfde92_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十七条（节选）　市或者区、县（市）建设主管部门按照建设工程竣工联合验收的规定，对列入城建档案接收范围内的建设工程档案进行验收。
明列依据与办理记录核对
-/
def check_0567c9cbefc0_17 : Rule :=
  ⟨"市或者区、县（市）建设主管部门", .record, .rule, "按照建设工程竣工联合验收的规定", "对列入城建档案接收范围内的建设工程档案进行验收"⟩
theorem rule_0567c9cbefc0_17 (e : Evidence) :
    review check_0567c9cbefc0_17 e = .matched ↔ confirmed check_0567c9cbefc0_17 e :=
  matched_iff check_0567c9cbefc0_17 e
example : tests check_0567c9cbefc0_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十九条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_f4a13763b3db_19 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_f4a13763b3db_19 (e : Evidence) :
    review check_f4a13763b3db_19 e = .matched ↔ confirmed check_f4a13763b3db_19 e :=
  matched_iff check_f4a13763b3db_19 e
example : tests check_f4a13763b3db_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十四条（节选）　技术合同的价款、报酬或使用费结算支付办法，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_9eb3f11d76c3_14 : Rule :=
  ⟨"技术合同的价款、报酬或使用费结算支付办法，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_9eb3f11d76c3_14 (e : Evidence) :
    review check_9eb3f11d76c3_14 e = .matched ↔ confirmed check_9eb3f11d76c3_14 e :=
  matched_iff check_9eb3f11d76c3_14 e
example : tests check_9eb3f11d76c3_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十四条（节选）　政务部门应当按照统一的标准规范采集和处理政务数据资源，
明列依据与办理记录核对
-/
def check_b0fc2a046ba2_14 : Rule :=
  ⟨"政务部门", .duty, .standard, "按照统一的标准", "规范采集和处理政务数据资源"⟩
theorem rule_b0fc2a046ba2_14 (e : Evidence) :
    review check_b0fc2a046ba2_14 e = .matched ↔ confirmed check_b0fc2a046ba2_14 e :=
  matched_iff check_b0fc2a046ba2_14 e
example : tests check_b0fc2a046ba2_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十三条（节选）　划入生态保护红线范围内的湿地，按照有关生态保护红线的规定管理。
明列依据与办理记录核对
-/
def check_72b2a6ac4a80_13 : Rule :=
  ⟨"划入生态保护红线范围内的湿地，", .record, .rule, "按照有关生态保护红线的规定", "管理"⟩
theorem rule_72b2a6ac4a80_13 (e : Evidence) :
    review check_72b2a6ac4a80_13 e = .matched ↔ confirmed check_72b2a6ac4a80_13 e :=
  matched_iff check_72b2a6ac4a80_13 e
example : tests check_72b2a6ac4a80_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十五条（节选）　企业开发新技术、新产品、新工艺或者从事核心技术、关键技术和公共技术研究的，按照有关规定享受研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免等优惠待遇。
明列依据与办理记录核对
-/
def check_c66ead70a2b7_25 : Rule :=
  ⟨"企业开发新技术、新产品、新工艺或者从事核心技术、关键技术和公共技术研究的，", .record, .rule, "按照有关规定", "享受研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免等优惠待遇"⟩
theorem rule_c66ead70a2b7_25 (e : Evidence) :
    review check_c66ead70a2b7_25 e = .matched ↔ confirmed check_c66ead70a2b7_25 e :=
  matched_iff check_c66ead70a2b7_25 e
example : tests check_c66ead70a2b7_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
