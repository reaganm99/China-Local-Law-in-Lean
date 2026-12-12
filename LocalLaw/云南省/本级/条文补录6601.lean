import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第二十二条（节选）　从事继续教育的工作人员在继续教育管理工作中不履行职责、弄虚作假的，由所在单位或者上级主管部门责令改正，
机关承办候选逐项核对
-/
def check_8d91c83b2b61_22 : Rule :=
  ⟨"从事继续教育的工作人员在继续教育管理工作中不履行职责、弄虚作假的，", "所在单位", "上级主管部门", "责令改正"⟩
theorem rule_8d91c83b2b61_22 (e : Evidence) :
    review check_8d91c83b2b61_22 e = .found ↔ (e check_8d91c83b2b61_22).applicable = .yes ∧
      (documented check_8d91c83b2b61_22 e check_8d91c83b2b61_22.first ∨ documented check_8d91c83b2b61_22 e check_8d91c83b2b61_22.second) :=
  found_iff check_8d91c83b2b61_22 e
example : tests check_8d91c83b2b61_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第十六条（节选）　对贯彻执行本条例，在建设和保护体育设施工作中取得显著成绩的组织和个人，由县级以上人民政府或者体育行政部门给予奖励。
机关承办候选逐项核对
-/
def check_700b1c6fe47b_16 : Rule :=
  ⟨"对贯彻执行本条例，在建设和保护体育设施工作中取得显著成绩的组织和个人，", "县级以上人民政府", "体育行政部门", "给予奖励"⟩
theorem rule_700b1c6fe47b_16 (e : Evidence) :
    review check_700b1c6fe47b_16 e = .found ↔ (e check_700b1c6fe47b_16).applicable = .yes ∧
      (documented check_700b1c6fe47b_16 e check_700b1c6fe47b_16.first ∨ documented check_700b1c6fe47b_16 e check_700b1c6fe47b_16.second) :=
  found_iff check_700b1c6fe47b_16 e
example : tests check_700b1c6fe47b_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第二十条（节选）　违反本条例第十五条、第十六条、第十八条第二款规定的，由语言文字工作部门或者有关行政部门责令用字单位限期改正；
机关承办候选逐项核对
-/
def check_9425964b76fa_20 : Rule :=
  ⟨"违反本条例第十五条、第十六条、第十八条第二款规定的，", "语言文字工作部门", "有关行政部门", "责令用字单位限期改正"⟩
theorem rule_9425964b76fa_20 (e : Evidence) :
    review check_9425964b76fa_20 e = .found ↔ (e check_9425964b76fa_20).applicable = .yes ∧
      (documented check_9425964b76fa_20 e check_9425964b76fa_20.first ∨ documented check_9425964b76fa_20 e check_9425964b76fa_20.second) :=
  found_iff check_9425964b76fa_20 e
example : tests check_9425964b76fa_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第二十二条（节选）　国家工作人员在地质环境保护工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的，由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_e38c14fe24de_22 : Rule :=
  ⟨"国家工作人员在地质环境保护工作中玩忽职守、徇私舞弊、滥用职权，尚不构成犯罪的，", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_e38c14fe24de_22 (e : Evidence) :
    review check_e38c14fe24de_22 e = .found ↔ (e check_e38c14fe24de_22).applicable = .yes ∧
      (documented check_e38c14fe24de_22 e check_e38c14fe24de_22.first ∨ documented check_e38c14fe24de_22 e check_e38c14fe24de_22.second) :=
  found_iff check_e38c14fe24de_22 e
example : tests check_e38c14fe24de_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二十二条（节选）　情节严重的，由上级主管机关或者所在单位依法给予责任人员行政处分。
机关承办候选逐项核对
-/
def check_793b1d32662b_22 : Rule :=
  ⟨"情节严重的，", "上级主管机关", "所在单位", "依法给予责任人员行政处分"⟩
theorem rule_793b1d32662b_22 (e : Evidence) :
    review check_793b1d32662b_22 e = .found ↔ (e check_793b1d32662b_22).applicable = .yes ∧
      (documented check_793b1d32662b_22 e check_793b1d32662b_22.first ∨ documented check_793b1d32662b_22 e check_793b1d32662b_22.second) :=
  found_iff check_793b1d32662b_22 e
example : tests check_793b1d32662b_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第五十条（节选）　违反本办法规定，情节轻微的，由行为人所在单位或者其居住地的村（居）民委员会给予批评教育，
机关承办候选逐项核对
-/
def check_8db231baf677_50 : Rule :=
  ⟨"违反本办法规定，情节轻微的，", "行为人所在单位", "其居住地的村（居）民委员会", "给予批评教育"⟩
theorem rule_8db231baf677_50 (e : Evidence) :
    review check_8db231baf677_50 e = .found ↔ (e check_8db231baf677_50).applicable = .yes ∧
      (documented check_8db231baf677_50 e check_8db231baf677_50.first ∨ documented check_8db231baf677_50 e check_8db231baf677_50.second) :=
  found_iff check_8db231baf677_50 e
example : tests check_8db231baf677_50 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第九条（节选）　具体名额由村民会议或者村民代表会议讨论决定。
会议承办候选逐项核对
-/
def check_338b9f9fd12f_9 : Rule :=
  ⟨"具体名额", "村民会议", "村民代表会议", "讨论决定"⟩
theorem rule_338b9f9fd12f_9 (e : Evidence) :
    review check_338b9f9fd12f_9 e = .found ↔ (e check_338b9f9fd12f_9).applicable = .yes ∧
      (documented check_338b9f9fd12f_9 e check_338b9f9fd12f_9.first ∨ documented check_338b9f9fd12f_9 e check_338b9f9fd12f_9.second) :=
  found_iff check_338b9f9fd12f_9 e
example : tests check_338b9f9fd12f_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十五条（节选）　违反本条例其他规定的，由住房城乡建设行政主管部门或者有关主管部门依照相关法律、法规的规定予以处罚。
机关承办候选逐项核对
-/
def check_15849bb47fa9_45 : Rule :=
  ⟨"违反本条例其他规定的，", "住房城乡建设行政主管部门", "有关主管部门", "依照相关法律、法规的规定予以处罚"⟩
theorem rule_15849bb47fa9_45 (e : Evidence) :
    review check_15849bb47fa9_45 e = .found ↔ (e check_15849bb47fa9_45).applicable = .yes ∧
      (documented check_15849bb47fa9_45 e check_15849bb47fa9_45.first ∨ documented check_15849bb47fa9_45 e check_15849bb47fa9_45.second) :=
  found_iff check_15849bb47fa9_45 e
example : tests check_15849bb47fa9_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第八条（节选）　建设项目可行性研究报告的投资估算由发展计划行政主管部门或者经济贸易行政主管部门负责审批，
机关承办候选逐项核对
-/
def check_1822cd00a144_8 : Rule :=
  ⟨"建设项目可行性研究报告的投资估算", "发展计划行政主管部门", "经济贸易行政主管部门", "负责审批"⟩
theorem rule_1822cd00a144_8 (e : Evidence) :
    review check_1822cd00a144_8 e = .found ↔ (e check_1822cd00a144_8).applicable = .yes ∧
      (documented check_1822cd00a144_8 e check_1822cd00a144_8.first ∨ documented check_1822cd00a144_8 e check_1822cd00a144_8.second) :=
  found_iff check_1822cd00a144_8 e
example : tests check_1822cd00a144_8 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三十一条（节选）　技术市场管理人员滥用职权、徇私舞弊的，由所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_082ac1a05497_31 : Rule :=
  ⟨"技术市场管理人员滥用职权、徇私舞弊的，", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_082ac1a05497_31 (e : Evidence) :
    review check_082ac1a05497_31 e = .found ↔ (e check_082ac1a05497_31).applicable = .yes ∧
      (documented check_082ac1a05497_31 e check_082ac1a05497_31.first ∨ documented check_082ac1a05497_31 e check_082ac1a05497_31.second) :=
  found_iff check_082ac1a05497_31 e
example : tests check_082ac1a05497_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第九条（节选）　在抗旱工作中做出突出贡献的单位和个人，由县级以上人民政府或者县级以上人民政府防汛抗旱指挥机构给予表彰奖励。
机关承办候选逐项核对
-/
def check_a6530fa5b52f_9 : Rule :=
  ⟨"在抗旱工作中做出突出贡献的单位和个人，", "县级以上人民政府", "县级以上人民政府防汛抗旱指挥机构", "给予表彰奖励"⟩
theorem rule_a6530fa5b52f_9 (e : Evidence) :
    review check_a6530fa5b52f_9 e = .found ↔ (e check_a6530fa5b52f_9).applicable = .yes ∧
      (documented check_a6530fa5b52f_9 e check_a6530fa5b52f_9.first ∨ documented check_a6530fa5b52f_9 e check_a6530fa5b52f_9.second) :=
  found_iff check_a6530fa5b52f_9 e
example : tests check_a6530fa5b52f_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第三十七条（节选）　本条例规定的行政处罚，由县级以上人民政府水行政主管部门或者有关行政部门按照职责和权限实施。
机关承办候选逐项核对
-/
def check_9b95c1a0a03f_37 : Rule :=
  ⟨"本条例规定的行政处罚，", "县级以上人民政府水行政主管部门", "有关行政部门", "按照职责和权限实施"⟩
theorem rule_9b95c1a0a03f_37 (e : Evidence) :
    review check_9b95c1a0a03f_37 e = .found ↔ (e check_9b95c1a0a03f_37).applicable = .yes ∧
      (documented check_9b95c1a0a03f_37 e check_9b95c1a0a03f_37.first ∨ documented check_9b95c1a0a03f_37 e check_9b95c1a0a03f_37.second) :=
  found_iff check_9b95c1a0a03f_37 e
example : tests check_9b95c1a0a03f_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十六条（节选）　法制宣传教育工作未达到验收标准的地区、单位，由同级人民政府法制宣传教育主管机关或主管部门给予通报批评，
机关承办候选逐项核对
-/
def check_1b19e59470e3_26 : Rule :=
  ⟨"法制宣传教育工作未达到验收标准的地区、单位，", "同级人民政府法制宣传教育主管机关", "主管部门", "给予通报批评"⟩
theorem rule_1b19e59470e3_26 (e : Evidence) :
    review check_1b19e59470e3_26 e = .found ↔ (e check_1b19e59470e3_26).applicable = .yes ∧
      (documented check_1b19e59470e3_26 e check_1b19e59470e3_26.first ∨ documented check_1b19e59470e3_26 e check_1b19e59470e3_26.second) :=
  found_iff check_1b19e59470e3_26 e
example : tests check_1b19e59470e3_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第九条（节选）　农村集体经济组织或者村民委员会，对承包给村民的责任山和划定的自留山及其他有偿开发的宜林荒山，应当签订绿化造林合同，超过合同期限未绿化造林的，由集体经济组织或者村民委员会收回组织绿化造林。
机关承办候选逐项核对
-/
def check_7b28f62dd237_9 : Rule :=
  ⟨"农村集体经济组织或者村民委员会，对承包给村民的责任山和划定的自留山及其他有偿开发的宜林荒山，应当签订绿化造林合同，超过合同期限未绿化造林的，", "集体经济组织", "村民委员会", "收回组织绿化造林"⟩
theorem rule_7b28f62dd237_9 (e : Evidence) :
    review check_7b28f62dd237_9 e = .found ↔ (e check_7b28f62dd237_9).applicable = .yes ∧
      (documented check_7b28f62dd237_9 e check_7b28f62dd237_9.first ∨ documented check_7b28f62dd237_9 e check_7b28f62dd237_9.second) :=
  found_iff check_7b28f62dd237_9 e
example : tests check_7b28f62dd237_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十四条（节选）　对在绿化造林工作中做出显著成绩的单位和个人，由各级人民政府或者绿化委员会进行表彰奖励。
机关承办候选逐项核对
-/
def check_7b28f62dd237_24 : Rule :=
  ⟨"对在绿化造林工作中做出显著成绩的单位和个人，", "各级人民政府", "绿化委员会", "进行表彰奖励"⟩
theorem rule_7b28f62dd237_24 (e : Evidence) :
    review check_7b28f62dd237_24 e = .found ↔ (e check_7b28f62dd237_24).applicable = .yes ∧
      (documented check_7b28f62dd237_24 e check_7b28f62dd237_24.first ∨ documented check_7b28f62dd237_24 e check_7b28f62dd237_24.second) :=
  found_iff check_7b28f62dd237_24 e
example : tests check_7b28f62dd237_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十条（节选）　用人单位违反本条例第十二条规定收取职工钱物的，由劳动保障行政部门或者人事行政部门责令限期退还，
机关承办候选逐项核对
-/
def check_64f566872831_40 : Rule :=
  ⟨"用人单位违反本条例第十二条规定收取职工钱物的，", "劳动保障行政部门", "人事行政部门", "责令限期退还"⟩
theorem rule_64f566872831_40 (e : Evidence) :
    review check_64f566872831_40 e = .found ↔ (e check_64f566872831_40).applicable = .yes ∧
      (documented check_64f566872831_40 e check_64f566872831_40.first ∨ documented check_64f566872831_40 e check_64f566872831_40.second) :=
  found_iff check_64f566872831_40 e
example : tests check_64f566872831_40 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第三条（节选）　在防洪工作中作出显著成绩的单位和个人，由县级以上人民政府或者有关部门给予表彰奖励。
机关承办候选逐项核对
-/
def check_2ad8874db37a_3 : Rule :=
  ⟨"在防洪工作中作出显著成绩的单位和个人，", "县级以上人民政府", "有关部门", "给予表彰奖励"⟩
theorem rule_2ad8874db37a_3 (e : Evidence) :
    review check_2ad8874db37a_3 e = .found ↔ (e check_2ad8874db37a_3).applicable = .yes ∧
      (documented check_2ad8874db37a_3 e check_2ad8874db37a_3.first ∨ documented check_2ad8874db37a_3 e check_2ad8874db37a_3.second) :=
  found_iff check_2ad8874db37a_3 e
example : tests check_2ad8874db37a_3 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
