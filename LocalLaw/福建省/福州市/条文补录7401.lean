import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第六条（节选）　财政、自然资源和规划、城乡建设、生态环境、文化和旅游、城市管理、民族宗教以及其他有关部门按照各自职责，做好古树名木保护管理相关工作。
明列依据与办理记录核对
-/
def check_b3096f3b2d62_6 : Rule :=
  ⟨"财政、自然资源和规划、城乡建设、生态环境、文化和旅游、城市管理、民族宗教以及其他有关部门", .record, .division, "按照各自职责", "做好古树名木保护管理相关工作"⟩
theorem rule_b3096f3b2d62_6 (e : Evidence) :
    review check_b3096f3b2d62_6 e = .matched ↔ confirmed check_b3096f3b2d62_6 e :=
  matched_iff check_b3096f3b2d62_6 e
example : tests check_b3096f3b2d62_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十条（节选）　根据福州市城市总体规划，划定一级、二级温泉保护区。
明列依据与办理记录核对
-/
def check_dd06532b5e90_20 : Rule :=
  ⟨"", .record, .plan, "根据福州市城市总体规划", "划定一级、二级温泉保护区"⟩
theorem rule_dd06532b5e90_20 (e : Evidence) :
    review check_dd06532b5e90_20 e = .matched ↔ confirmed check_dd06532b5e90_20 e :=
  matched_iff check_dd06532b5e90_20 e
example : tests check_dd06532b5e90_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第九条（节选）　新建项目的供水设施，应当按照一户一表、水表出户的要求设计、建设，
明列依据与办理记录核对
-/
def check_d57f67a8d2c5_9 : Rule :=
  ⟨"新建项目的供水设施，", .duty, .requirement, "按照一户一表、水表出户的要求", "设计、建设"⟩
theorem rule_d57f67a8d2c5_9 (e : Evidence) :
    review check_d57f67a8d2c5_9 e = .matched ↔ confirmed check_d57f67a8d2c5_9 e :=
  matched_iff check_d57f67a8d2c5_9 e
example : tests check_d57f67a8d2c5_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十条（节选）　华侨、港澳台同胞和外国人的殡葬管理，按有关规定执行。
明列依据与办理记录核对
-/
def check_76ae26ece708_10 : Rule :=
  ⟨"华侨、港澳台同胞和外国人的殡葬管理，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_76ae26ece708_10 (e : Evidence) :
    review check_76ae26ece708_10 e = .matched ↔ confirmed check_76ae26ece708_10 e :=
  matched_iff check_76ae26ece708_10 e
example : tests check_76ae26ece708_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第五条（节选）　市、县（市、区）生态环境、农业农村、财政、文化和旅游等有关部门，按照各自职责做好湿地保护相关工作。
明列依据与办理记录核对
-/
def check_39f63e2f1184_5 : Rule :=
  ⟨"市、县（市、区）生态环境、农业农村、财政、文化和旅游等有关部门，", .record, .division, "按照各自职责", "做好湿地保护相关工作"⟩
theorem rule_39f63e2f1184_5 (e : Evidence) :
    review check_39f63e2f1184_5 e = .matched ↔ confirmed check_39f63e2f1184_5 e :=
  matched_iff check_39f63e2f1184_5 e
example : tests check_39f63e2f1184_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第四条（节选）　开发区可设立对外贸易企业，按国家规定，自主经营进出口贸易。
明列依据与办理记录核对
-/
def check_de5e858c9b1f_4 : Rule :=
  ⟨"开发区可设立对外贸易企业，", .record, .rule, "按国家规定", "自主经营进出口贸易"⟩
theorem rule_de5e858c9b1f_4 (e : Evidence) :
    review check_de5e858c9b1f_4 e = .matched ↔ confirmed check_de5e858c9b1f_4 e :=
  matched_iff check_de5e858c9b1f_4 e
example : tests check_de5e858c9b1f_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十三条（节选）　企业按国家规定支付或提取中方职工的社会保险、福利费用和住房补助基金。
明列依据与办理记录核对
-/
def check_de5e858c9b1f_33 : Rule :=
  ⟨"企业", .record, .rule, "按国家规定", "支付或提取中方职工的社会保险、福利费用和住房补助基金"⟩
theorem rule_de5e858c9b1f_33 (e : Evidence) :
    review check_de5e858c9b1f_33 e = .matched ↔ confirmed check_de5e858c9b1f_33 e :=
  matched_iff check_de5e858c9b1f_33 e
example : tests check_de5e858c9b1f_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第六条（节选）　县级各主管部门根据工作需要，设置统计检查机构或者配备统计检查员。
实际情况和需要核对
-/
def check_92a800910462_6 : Rule :=
  ⟨"县级各主管部门", .record, .need, "根据工作需要", "设置统计检查机构或者配备统计检查员"⟩
theorem rule_92a800910462_6 (e : Evidence) :
    review check_92a800910462_6 e = .matched ↔ confirmed check_92a800910462_6 e :=
  matched_iff check_92a800910462_6 e
example : tests check_92a800910462_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第四条（节选）　规划、土地、建设、财政、园林、铁路、公路、水利、矿产、农垦、水土保持等行政部门，按照各自职责，共同做好绿化保护带的管理工作。
明列依据与办理记录核对
-/
def check_f7de1b83eb1d_4 : Rule :=
  ⟨"规划、土地、建设、财政、园林、铁路、公路、水利、矿产、农垦、水土保持等行政部门，", .record, .division, "按照各自职责", "共同做好绿化保护带的管理工作"⟩
theorem rule_f7de1b83eb1d_4 (e : Evidence) :
    review check_f7de1b83eb1d_4 e = .matched ↔ confirmed check_f7de1b83eb1d_4 e :=
  matched_iff check_f7de1b83eb1d_4 e
example : tests check_f7de1b83eb1d_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十四条（节选）　按照国家有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_30687452a989_14 : Rule :=
  ⟨"", .record, .rule, "按照国家有关法律、法规的规定", "处理"⟩
theorem rule_30687452a989_14 (e : Evidence) :
    review check_30687452a989_14 e = .matched ↔ confirmed check_30687452a989_14 e :=
  matched_iff check_30687452a989_14 e
example : tests check_30687452a989_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十三条（节选）　按国家规定享受海关减免税优惠的进口货物，
明列依据与办理记录核对
-/
def check_30687452a989_33 : Rule :=
  ⟨"", .record, .rule, "按国家规定", "享受海关减免税优惠的进口货物"⟩
theorem rule_30687452a989_33 (e : Evidence) :
    review check_30687452a989_33 e = .matched ↔ confirmed check_30687452a989_33 e :=
  matched_iff check_30687452a989_33 e
example : tests check_30687452a989_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
