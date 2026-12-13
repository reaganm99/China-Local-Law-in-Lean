import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十三条（节选）　财政、统计、房地、工商、税务等部门，按照各自职责，共同做好全市住房公积金的管理工作。
明列依据与办理记录核对
-/
def check_9910a0d76cfa_13 : Rule :=
  ⟨"财政、统计、房地、工商、税务等部门，", .record, .division, "按照各自职责", "共同做好全市住房公积金的管理工作"⟩
theorem rule_9910a0d76cfa_13 (e : Evidence) :
    review check_9910a0d76cfa_13 e = .matched ↔ confirmed check_9910a0d76cfa_13 e :=
  matched_iff check_9910a0d76cfa_13 e
example : tests check_9910a0d76cfa_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十条（节选）　市、县（市、区）人民政府对在体育事业发展中做出突出贡献的组织和个人，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_c7284fbcbe79_10 : Rule :=
  ⟨"市、县（市、区）人民政府对在体育事业发展中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_c7284fbcbe79_10 (e : Evidence) :
    review check_c7284fbcbe79_10 e = .matched ↔ confirmed check_c7284fbcbe79_10 e :=
  matched_iff check_c7284fbcbe79_10 e
example : tests check_c7284fbcbe79_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十四条（节选）　新建、改建、扩建居民住宅区，应当按照国家《城市社区体育设施建设用地指标》的规定配套建设体育设施。
明列依据与办理记录核对
-/
def check_4d6bf2d4a39f_14 : Rule :=
  ⟨"新建、改建、扩建居民住宅区，", .duty, .rule, "按照国家《城市社区体育设施建设用地指标》的规定", "配套建设体育设施"⟩
theorem rule_4d6bf2d4a39f_14 (e : Evidence) :
    review check_4d6bf2d4a39f_14 e = .matched ↔ confirmed check_4d6bf2d4a39f_14 e :=
  matched_iff check_4d6bf2d4a39f_14 e
example : tests check_4d6bf2d4a39f_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第二十三条（节选）　养老机构终止服务的，按照规定进行清算，
明列依据与办理记录核对
-/
def check_b05487710c02_23 : Rule :=
  ⟨"养老机构终止服务的，", .record, .rule, "按照规定", "进行清算"⟩
theorem rule_b05487710c02_23 (e : Evidence) :
    review check_b05487710c02_23 e = .matched ↔ confirmed check_b05487710c02_23 e :=
  matched_iff check_b05487710c02_23 e
example : tests check_b05487710c02_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第四条（节选）　住建、城乡管委、财政、国土、规划、文物、绿化委员会办公室等相关部门，按照各自职责协助做好古树名木保护管理工作。
明列依据与办理记录核对
-/
def check_0b4e1c458090_4 : Rule :=
  ⟨"住建、城乡管委、财政、国土、规划、文物、绿化委员会办公室等相关部门，", .record, .division, "按照各自职责", "协助做好古树名木保护管理工作"⟩
theorem rule_0b4e1c458090_4 (e : Evidence) :
    review check_0b4e1c458090_4 e = .matched ↔ confirmed check_0b4e1c458090_4 e :=
  matched_iff check_0b4e1c458090_4 e
example : tests check_0b4e1c458090_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第十一条（节选）　列入城乡建设档案接收范围的工程，城乡建设档案管理机构按照建设工程竣工联合验收的规定对工程档案进行接收。
明列依据与办理记录核对
-/
def check_3241ce50f9c9_11 : Rule :=
  ⟨"列入城乡建设档案接收范围的工程，城乡建设档案管理机构", .record, .rule, "按照建设工程竣工联合验收的规定", "对工程档案进行接收"⟩
theorem rule_3241ce50f9c9_11 (e : Evidence) :
    review check_3241ce50f9c9_11 e = .matched ↔ confirmed check_3241ce50f9c9_11 e :=
  matched_iff check_3241ce50f9c9_11 e
example : tests check_3241ce50f9c9_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五十四条（节选）　对古树名木的保护和管理依照有关法律法规和《太原市古树名木保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_c2ddfae5d921_54 : Rule :=
  ⟨"对古树名木的保护和管理", .record, .rule, "依照有关法律法规和《太原市古树名木保护条例》的规定", "执行"⟩
theorem rule_c2ddfae5d921_54 (e : Evidence) :
    review check_c2ddfae5d921_54 e = .matched ↔ confirmed check_c2ddfae5d921_54 e :=
  matched_iff check_c2ddfae5d921_54 e
example : tests check_c2ddfae5d921_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第十六条（节选）　晋阳湖保护区按照功能和保护要求，划分为三级保护区。
明列依据与办理记录核对
-/
def check_d7d3b02e592c_16 : Rule :=
  ⟨"晋阳湖保护区", .record, .requirement, "按照功能和保护要求", "划分为三级保护区"⟩
theorem rule_d7d3b02e592c_16 (e : Evidence) :
    review check_d7d3b02e592c_16 e = .matched ↔ confirmed check_d7d3b02e592c_16 e :=
  matched_iff check_d7d3b02e592c_16 e
example : tests check_d7d3b02e592c_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第三十条（节选）　河湖长的设立、职责确定和工作机制，按照河湖长制的有关规定执行。
明列依据与办理记录核对
-/
def check_d7d3b02e592c_30 : Rule :=
  ⟨"河湖长的设立、职责确定和工作机制，", .record, .rule, "按照河湖长制的有关规定", "执行"⟩
theorem rule_d7d3b02e592c_30 (e : Evidence) :
    review check_d7d3b02e592c_30 e = .matched ↔ confirmed check_d7d3b02e592c_30 e :=
  matched_iff check_d7d3b02e592c_30 e
example : tests check_d7d3b02e592c_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第三十二条（节选）　华侨、港、澳、台同胞回本行政区域内安葬及在本行政区域内死亡的外国籍人员的安葬事宜，按国家规定办理。
明列依据与办理记录核对
-/
def check_da2ff37411b1_32 : Rule :=
  ⟨"华侨、港、澳、台同胞回本行政区域内安葬及在本行政区域内死亡的外国籍人员的安葬事宜，", .record, .rule, "按国家规定", "办理"⟩
theorem rule_da2ff37411b1_32 (e : Evidence) :
    review check_da2ff37411b1_32 e = .matched ↔ confirmed check_da2ff37411b1_32 e :=
  matched_iff check_da2ff37411b1_32 e
example : tests check_da2ff37411b1_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十六条（节选）　政府其他有关部门应当根据政府科技发展计划，围绕重点，
明列依据与办理记录核对
-/
def check_7aa0757f96b2_26 : Rule :=
  ⟨"政府其他有关部门", .duty, .plan, "根据政府科技发展计划", "围绕重点"⟩
theorem rule_7aa0757f96b2_26 (e : Evidence) :
    review check_7aa0757f96b2_26 e = .matched ↔ confirmed check_7aa0757f96b2_26 e :=
  matched_iff check_7aa0757f96b2_26 e
example : tests check_7aa0757f96b2_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十六条（节选）　快递专用电动三轮车的管理，按照国务院《快递暂行条例》的规定执行。
明列依据与办理记录核对
-/
def check_58a46af76686_76 : Rule :=
  ⟨"快递专用电动三轮车的管理，", .record, .rule, "按照国务院《快递暂行条例》的规定", "执行"⟩
theorem rule_58a46af76686_76 (e : Evidence) :
    review check_58a46af76686_76 e = .matched ↔ confirmed check_58a46af76686_76 e :=
  matched_iff check_58a46af76686_76 e
example : tests check_58a46af76686_76 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
