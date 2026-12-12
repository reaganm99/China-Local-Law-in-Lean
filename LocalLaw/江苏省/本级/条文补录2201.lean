import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二十条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_eb2e8e50a99c_20 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_eb2e8e50a99c_20 (e : Evidence) :
    review check_eb2e8e50a99c_20 e = .missing ↔ gap check_eb2e8e50a99c_20 e :=
  gap_iff check_eb2e8e50a99c_20 e
example : tests check_eb2e8e50a99c_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十条（节选）　城镇其他人员所需的计划生育技术服务基本项目的费用由县（市、区）财政支付。
办理管理主体
-/
def check_eb2e8e50a99c_40 : Rule := ⟨"城镇其他人员所需的计划生育技术服务基本项目的费用", "县（市、区）财政", .administer, "支付", false, false⟩
theorem rule_eb2e8e50a99c_40 (e : Evidence) :
    review check_eb2e8e50a99c_40 e = .missing ↔ gap check_eb2e8e50a99c_40 e :=
  gap_iff check_eb2e8e50a99c_40 e
example : tests check_eb2e8e50a99c_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二条（节选）　专门委员会的设立、撤销和名称变更，由省人民代表大会决定。
决定审批主体
-/
def check_e2fabd448f96_2 : Rule := ⟨"专门委员会的设立、撤销和名称变更，", "省人民代表大会", .decide, "决定", false, false⟩
theorem rule_e2fabd448f96_2 (e : Evidence) :
    review check_e2fabd448f96_2 e = .missing ↔ gap check_e2fabd448f96_2 e :=
  gap_iff check_e2fabd448f96_2 e
example : tests check_e2fabd448f96_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十二条（节选）　主任委员出缺的时候，由省人民代表大会常务委员会主任会议确定一位副主任委员主持工作。
决定审批主体
-/
def check_e2fabd448f96_12 : Rule := ⟨"主任委员出缺的时候，", "省人民代表大会常务委员会主任会议", .decide, "确定一位副主任委员主持工作", false, false⟩
theorem rule_e2fabd448f96_12 (e : Evidence) :
    review check_e2fabd448f96_12 e = .missing ↔ gap check_e2fabd448f96_12 e :=
  gap_iff check_e2fabd448f96_12 e
example : tests check_e2fabd448f96_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第十一条（节选）　代表在省人民代表大会闭会期间提出的建议、批评和意见由省人民代表大会常务委员会代表工作机构受理。
办理管理主体
-/
def check_dc69ed600c13_11 : Rule := ⟨"代表在省人民代表大会闭会期间提出的建议、批评和意见", "省人民代表大会常务委员会代表工作机构", .administer, "受理", false, false⟩
theorem rule_dc69ed600c13_11 (e : Evidence) :
    review check_dc69ed600c13_11 e = .missing ↔ gap check_dc69ed600c13_11 e :=
  gap_iff check_dc69ed600c13_11 e
example : tests check_dc69ed600c13_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十五条（节选）　常务委员会分组会议由主任会议确定若干名召集人，
决定审批主体
-/
def check_4ed353778875_15 : Rule := ⟨"常务委员会分组会议", "主任会议", .decide, "确定若干名召集人", false, false⟩
theorem rule_4ed353778875_15 (e : Evidence) :
    review check_4ed353778875_15 e = .missing ↔ gap check_4ed353778875_15 e :=
  gap_iff check_4ed353778875_15 e
example : tests check_4ed353778875_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十四条（节选）　设区的市人民代表大会及其常务委员会制定的地方性法规报省人民代表大会常务委员会批准，由法制委员会审查提出意见，
决定审批主体
-/
def check_4ed353778875_34 : Rule := ⟨"设区的市人民代表大会及其常务委员会制定的地方性法规报省人民代表大会常务委员会批准，", "法制委员会", .decide, "审查提出意见", false, false⟩
theorem rule_4ed353778875_34 (e : Evidence) :
    review check_4ed353778875_34 e = .missing ↔ gap check_4ed353778875_34 e :=
  gap_iff check_4ed353778875_34 e
example : tests check_4ed353778875_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十九条（节选）　列入常务委员会会议议程的议案经审议后，需要交付表决的，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_4ed353778875_49 : Rule := ⟨"列入常务委员会会议议程的议案经审议后，需要交付表决的，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_4ed353778875_49 (e : Evidence) :
    review check_4ed353778875_49 e = .missing ↔ gap check_4ed353778875_49 e :=
  gap_iff check_4ed353778875_49 e
example : tests check_4ed353778875_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十八条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_294b2a91c307_18 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_294b2a91c307_18 (e : Evidence) :
    review check_294b2a91c307_18 e = .missing ↔ gap check_294b2a91c307_18 e :=
  gap_iff check_294b2a91c307_18 e
example : tests check_294b2a91c307_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十八条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_294b2a91c307_48 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_294b2a91c307_48 (e : Evidence) :
    review check_294b2a91c307_48 e = .missing ↔ gap check_294b2a91c307_48 e :=
  gap_iff check_294b2a91c307_48 e
example : tests check_294b2a91c307_48 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十七条（节选）　人民调解员的聘任办法，由省人民政府司法行政部门制定。
制定编制主体
-/
def check_1ea037ef26d3_17 : Rule := ⟨"人民调解员的聘任办法，", "省人民政府司法行政部门", .prepare, "制定", false, false⟩
theorem rule_1ea037ef26d3_17 (e : Evidence) :
    review check_1ea037ef26d3_17 e = .missing ↔ gap check_1ea037ef26d3_17 e :=
  gap_iff check_1ea037ef26d3_17 e
example : tests check_1ea037ef26d3_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十一条（节选）　人大常委会主任会议提出的撤销职务案由人大常委会会议审议。
决定审批主体
-/
def check_b945cfbd49e3_31 : Rule := ⟨"人大常委会主任会议提出的撤销职务案", "人大常委会会议", .decide, "审议", false, false⟩
theorem rule_b945cfbd49e3_31 (e : Evidence) :
    review check_b945cfbd49e3_31 e = .missing ↔ gap check_b945cfbd49e3_31 e :=
  gap_iff check_b945cfbd49e3_31 e
example : tests check_b945cfbd49e3_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第四条（节选）　宣誓仪式由本级人民代表大会会议主席团组织，
组织实施主体
-/
def check_03ca84255abe_4 : Rule := ⟨"宣誓仪式", "本级人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_03ca84255abe_4 (e : Evidence) :
    review check_03ca84255abe_4 e = .missing ↔ gap check_03ca84255abe_4 e :=
  gap_iff check_03ca84255abe_4 e
example : tests check_03ca84255abe_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第五条（节选）　宣誓仪式由本级人民代表大会常务委员会主任会议组织，
组织实施主体
-/
def check_03ca84255abe_5 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_03ca84255abe_5 (e : Evidence) :
    review check_03ca84255abe_5 e = .missing ↔ gap check_03ca84255abe_5 e :=
  gap_iff check_03ca84255abe_5 e
example : tests check_03ca84255abe_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第七条（节选）　宣誓仪式由本级人民代表大会常务委员会主任会议组织，
组织实施主体
-/
def check_03ca84255abe_7 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_03ca84255abe_7 (e : Evidence) :
    review check_03ca84255abe_7 e = .missing ↔ gap check_03ca84255abe_7 e :=
  gap_iff check_03ca84255abe_7 e
example : tests check_03ca84255abe_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_03ca84255abe_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_03ca84255abe_8 (e : Evidence) :
    review check_03ca84255abe_8 e = .missing ↔ gap check_03ca84255abe_8 e :=
  gap_iff check_03ca84255abe_8 e
example : tests check_03ca84255abe_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十条（节选）　公共数据实行统一目录管理和分类管理，具体办法由省人民政府制定。
制定编制主体
-/
def check_6b8312be9606_20 : Rule := ⟨"公共数据实行统一目录管理和分类管理，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_6b8312be9606_20 (e : Evidence) :
    review check_6b8312be9606_20 e = .missing ↔ gap check_6b8312be9606_20 e :=
  gap_iff check_6b8312be9606_20 e
example : tests check_6b8312be9606_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第六条（节选）　未核定公布为文物保护单位的不可移动文物（以下称未定级不可移动文物），由县级文物行政部门组织调查和审核，
组织实施主体
-/
def check_42e7901bd425_6 : Rule := ⟨"未核定公布为文物保护单位的不可移动文物（以下称未定级不可移动文物），", "县级文物行政部门", .organize, "组织调查和审核", false, false⟩
theorem rule_42e7901bd425_6 (e : Evidence) :
    review check_42e7901bd425_6 e = .missing ↔ gap check_42e7901bd425_6 e :=
  gap_iff check_42e7901bd425_6 e
example : tests check_42e7901bd425_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第八条（节选）　省核应急委员会设立专业工作组，由成员单位负责组建，
办理管理主体
-/
def check_933d4736365f_8 : Rule := ⟨"省核应急委员会设立专业工作组，", "成员单位", .administer, "负责组建", false, false⟩
theorem rule_933d4736365f_8 (e : Evidence) :
    review check_933d4736365f_8 e = .missing ↔ gap check_933d4736365f_8 e :=
  gap_iff check_933d4736365f_8 e
example : tests check_933d4736365f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十六条（节选）　场内核事故应急准备资金由核电厂营运单位承担。
办理管理主体
-/
def check_933d4736365f_26 : Rule := ⟨"场内核事故应急准备资金", "核电厂营运单位", .administer, "承担", false, false⟩
theorem rule_933d4736365f_26 (e : Evidence) :
    review check_933d4736365f_26 e = .missing ↔ gap check_933d4736365f_26 e :=
  gap_iff check_933d4736365f_26 e
example : tests check_933d4736365f_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第二十六条（节选）　具体办法由设区的市、县（市、区）人民政府制定。
制定编制主体
-/
def check_13b1277af2ef_26 : Rule := ⟨"具体办法", "设区的市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_13b1277af2ef_26 (e : Evidence) :
    review check_13b1277af2ef_26 e = .missing ↔ gap check_13b1277af2ef_26 e :=
  gap_iff check_13b1277af2ef_26 e
example : tests check_13b1277af2ef_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十条（节选）　受益和影响范围在两个市以上的流域性水利工程设施，由省水利部门管理；
办理管理主体
-/
def check_09d692cefa33_10 : Rule := ⟨"受益和影响范围在两个市以上的流域性水利工程设施，", "省水利部门", .administer, "管理", false, false⟩
theorem rule_09d692cefa33_10 (e : Evidence) :
    review check_09d692cefa33_10 e = .missing ↔ gap check_09d692cefa33_10 e :=
  gap_iff check_09d692cefa33_10 e
example : tests check_09d692cefa33_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十二条（节选）　利用堤坝做公路的，路面（含路面两侧各五十厘米的路肩）由交通运输部门负责管理、维修和养护；
办理管理主体
-/
def check_09d692cefa33_12 : Rule := ⟨"利用堤坝做公路的，路面（含路面两侧各五十厘米的路肩）", "交通运输部门", .administer, "负责管理、维修和养护", false, false⟩
theorem rule_09d692cefa33_12 (e : Evidence) :
    review check_09d692cefa33_12 e = .missing ↔ gap check_09d692cefa33_12 e :=
  gap_iff check_09d692cefa33_12 e
example : tests check_09d692cefa33_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十三条（节选）　河道中的航道，由交通运输部门负责管理。
办理管理主体
-/
def check_09d692cefa33_13 : Rule := ⟨"河道中的航道，", "交通运输部门", .administer, "负责管理", false, false⟩
theorem rule_09d692cefa33_13 (e : Evidence) :
    review check_09d692cefa33_13 e = .missing ↔ gap check_09d692cefa33_13 e :=
  gap_iff check_09d692cefa33_13 e
example : tests check_09d692cefa33_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十七条（节选）　具体计费办法和开征时间由省人民政府规定。
制定编制主体
-/
def check_09d692cefa33_27 : Rule := ⟨"具体计费办法和开征时间", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_09d692cefa33_27 (e : Evidence) :
    review check_09d692cefa33_27 e = .missing ↔ gap check_09d692cefa33_27 e :=
  gap_iff check_09d692cefa33_27 e
example : tests check_09d692cefa33_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第七条（节选）　水土流失调查结果报国务院水行政主管部门备案后，由省水行政主管部门向社会公告。
公告发布主体
-/
def check_b711265250c9_7 : Rule := ⟨"水土流失调查结果报国务院水行政主管部门备案后，", "省水行政主管部门", .publish, "向社会公告", false, false⟩
theorem rule_b711265250c9_7 (e : Evidence) :
    review check_b711265250c9_7 e = .missing ↔ gap check_b711265250c9_7 e :=
  gap_iff check_b711265250c9_7 e
example : tests check_b711265250c9_7 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第七条（节选）　自建水库由建设单位安排运行管理、维修养护、人员基本费用、除险加固等经费。
办理管理主体
-/
def check_d62f180aa3a4_7 : Rule := ⟨"自建水库", "建设单位", .administer, "安排运行管理、维修养护、人员基本费用、除险加固等经费", false, false⟩
theorem rule_d62f180aa3a4_7 (e : Evidence) :
    review check_d62f180aa3a4_7 e = .missing ↔ gap check_d62f180aa3a4_7 e :=
  gap_iff check_d62f180aa3a4_7 e
example : tests check_d62f180aa3a4_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第九条（节选）　农村集体经济组织在本集体经济组织所有的集体土地上投资修建水库，由省水行政主管部门审批。
决定审批主体
-/
def check_d62f180aa3a4_9 : Rule := ⟨"农村集体经济组织在本集体经济组织所有的集体土地上投资修建水库，", "省水行政主管部门", .decide, "审批", false, false⟩
theorem rule_d62f180aa3a4_9 (e : Evidence) :
    review check_d62f180aa3a4_9 e = .missing ↔ gap check_d62f180aa3a4_9 e :=
  gap_iff check_d62f180aa3a4_9 e
example : tests check_d62f180aa3a4_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第九条（节选）　国家重要水文测站的设立和调整，由省水行政主管部门报国务院水行政主管部门直属水文机构批准。
决定审批主体
-/
def check_ea3356327426_9 : Rule := ⟨"国家重要水文测站的设立和调整，", "省水行政主管部门报国务院水行政主管部门直属水文机构", .decide, "批准", false, false⟩
theorem rule_ea3356327426_9 (e : Evidence) :
    review check_ea3356327426_9 e = .missing ↔ gap check_ea3356327426_9 e :=
  gap_iff check_ea3356327426_9 e
example : tests check_ea3356327426_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十二条（节选）　全省和跨设区的市的水资源调查评价成果由省水行政主管部门组织审定，
组织实施主体
-/
def check_ea3356327426_22 : Rule := ⟨"全省和跨设区的市的水资源调查评价成果", "省水行政主管部门", .organize, "组织审定", false, false⟩
theorem rule_ea3356327426_22 (e : Evidence) :
    review check_ea3356327426_22 e = .missing ↔ gap check_ea3356327426_22 e :=
  gap_iff check_ea3356327426_22 e
example : tests check_ea3356327426_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第六十九条（节选）　具体办法由省财政、生态环境等有关主管部门制定。
制定编制主体
-/
def check_68c7c935e7ba_69 : Rule := ⟨"具体办法", "省财政、生态环境等有关主管部门", .prepare, "制定", false, false⟩
theorem rule_68c7c935e7ba_69 (e : Evidence) :
    review check_68c7c935e7ba_69 e = .missing ↔ gap check_68c7c935e7ba_69 e :=
  gap_iff check_68c7c935e7ba_69 e
example : tests check_68c7c935e7ba_69 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第六条（节选）　在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，由地方人民政府给予奖励。
办理管理主体
-/
def check_2ec49ccdef84_6 : Rule := ⟨"在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，", "地方人民政府", .administer, "给予奖励", false, false⟩
theorem rule_2ec49ccdef84_6 (e : Evidence) :
    review check_2ec49ccdef84_6 e = .missing ↔ gap check_2ec49ccdef84_6 e :=
  gap_iff check_2ec49ccdef84_6 e
example : tests check_2ec49ccdef84_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十四条（节选）　其他地区开采地下水实行总量控制，省水行政主管部门下达开采计划，由当地人民政府组织实施。
组织实施主体
-/
def check_2ec49ccdef84_14 : Rule := ⟨"其他地区开采地下水实行总量控制，省水行政主管部门下达开采计划，", "当地人民政府", .organize, "组织实施", false, false⟩
theorem rule_2ec49ccdef84_14 (e : Evidence) :
    review check_2ec49ccdef84_14 e = .missing ↔ gap check_2ec49ccdef84_14 e :=
  gap_iff check_2ec49ccdef84_14 e
example : tests check_2ec49ccdef84_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十条（节选）　水资源费由水行政主管部门负责征收。
办理管理主体
-/
def check_2ec49ccdef84_40 : Rule := ⟨"水资源费", "水行政主管部门", .administer, "负责征收", false, false⟩
theorem rule_2ec49ccdef84_40 (e : Evidence) :
    review check_2ec49ccdef84_40 e = .missing ↔ gap check_2ec49ccdef84_40 e :=
  gap_iff check_2ec49ccdef84_40 e
example : tests check_2ec49ccdef84_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第十二条（节选）　干线航道工程建设项目由县级以上地方人民政府负责组织实施。
办理管理主体
-/
def check_cea0c0e1bcaa_12 : Rule := ⟨"干线航道工程建设项目", "县级以上地方人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_cea0c0e1bcaa_12 (e : Evidence) :
    review check_cea0c0e1bcaa_12 e = .missing ↔ gap check_cea0c0e1bcaa_12 e :=
  gap_iff check_cea0c0e1bcaa_12 e
example : tests check_cea0c0e1bcaa_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第二十二条（节选）　经协商由有关航道建设工程的建设单位负责复建桥梁，
办理管理主体
-/
def check_cea0c0e1bcaa_22 : Rule := ⟨"经协商", "有关航道建设工程的建设单位", .administer, "负责复建桥梁", false, false⟩
theorem rule_cea0c0e1bcaa_22 (e : Evidence) :
    review check_cea0c0e1bcaa_22 e = .missing ↔ gap check_cea0c0e1bcaa_22 e :=
  gap_iff check_cea0c0e1bcaa_22 e
example : tests check_cea0c0e1bcaa_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十五条（节选）　确需护航的，由交通运输综合执法机构组织实施。
组织实施主体
-/
def check_cea0c0e1bcaa_45 : Rule := ⟨"确需护航的，", "交通运输综合执法机构", .organize, "组织实施", false, false⟩
theorem rule_cea0c0e1bcaa_45 (e : Evidence) :
    review check_cea0c0e1bcaa_45 e = .missing ↔ gap check_cea0c0e1bcaa_45 e :=
  gap_iff check_cea0c0e1bcaa_45 e
example : tests check_cea0c0e1bcaa_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四十六条（节选）　本省行政区域内已有的国家一、二等和省级基础测绘设置的永久性测量标志以及A、B、C级卫星导航定位点，由省测绘地理信息主管部门组织维护；
组织实施主体
-/
def check_c6c452e0011e_46 : Rule := ⟨"本省行政区域内已有的国家一、二等和省级基础测绘设置的永久性测量标志以及A、B、C级卫星导航定位点，", "省测绘地理信息主管部门", .organize, "组织维护", false, false⟩
theorem rule_c6c452e0011e_46 (e : Evidence) :
    review check_c6c452e0011e_46 e = .missing ↔ gap check_c6c452e0011e_46 e :=
  gap_iff check_c6c452e0011e_46 e
example : tests check_c6c452e0011e_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十二条（节选）　主要入海河流市界断面水质的监测由省生态环境主管部门负责，
办理管理主体
-/
def check_aed9ba28e3b9_22 : Rule := ⟨"主要入海河流市界断面水质的监测", "省生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_aed9ba28e3b9_22 (e : Evidence) :
    review check_aed9ba28e3b9_22 e = .missing ↔ gap check_aed9ba28e3b9_22 e :=
  gap_iff check_aed9ba28e3b9_22 e
example : tests check_aed9ba28e3b9_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十七条（节选）　单位专职消防队、志愿消防队参加扑救外单位火灾，以及有关单位协助灭火救援所损耗的物资，由火灾发生地人民政府给予补偿。
办理管理主体
-/
def check_01a9c73ee46d_67 : Rule := ⟨"单位专职消防队、志愿消防队参加扑救外单位火灾，以及有关单位协助灭火救援所损耗的物资，", "火灾发生地人民政府", .administer, "给予补偿", false, false⟩
theorem rule_01a9c73ee46d_67 (e : Evidence) :
    review check_01a9c73ee46d_67 e = .missing ↔ gap check_01a9c73ee46d_67 e :=
  gap_iff check_01a9c73ee46d_67 e
example : tests check_01a9c73ee46d_67 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_01a9c73ee46d_73 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_01a9c73ee46d_73 (e : Evidence) :
    review check_01a9c73ee46d_73 e = .missing ↔ gap check_01a9c73ee46d_73 e :=
  gap_iff check_01a9c73ee46d_73 e
example : tests check_01a9c73ee46d_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第十三条（节选）　渔业港口的认定，由渔业港口所在地设区的市、县（市、区）人民政府渔业渔政主管部门提出申请，
制定编制主体
-/
def check_8b440ac3f355_13 : Rule := ⟨"渔业港口的认定，", "渔业港口所在地设区的市、县（市、区）人民政府渔业渔政主管部门", .prepare, "提出申请", false, false⟩
theorem rule_8b440ac3f355_13 (e : Evidence) :
    review check_8b440ac3f355_13 e = .missing ↔ gap check_8b440ac3f355_13 e :=
  gap_iff check_8b440ac3f355_13 e
example : tests check_8b440ac3f355_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十五条（节选）　具体补偿办法由省人民政府渔业渔政主管部门制定，
制定编制主体
-/
def check_9467bd115ba2_15 : Rule := ⟨"具体补偿办法", "省人民政府渔业渔政主管部门", .prepare, "制定", false, false⟩
theorem rule_9467bd115ba2_15 (e : Evidence) :
    review check_9467bd115ba2_15 e = .missing ↔ gap check_9467bd115ba2_15 e :=
  gap_iff check_9467bd115ba2_15 e
example : tests check_9467bd115ba2_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第十四条（节选）　湿地名录的具体管理办法由省人民政府制定。
制定编制主体
-/
def check_76bd6ac33b75_14 : Rule := ⟨"湿地名录的具体管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_76bd6ac33b75_14 (e : Evidence) :
    review check_76bd6ac33b75_14 e = .missing ↔ gap check_76bd6ac33b75_14 e :=
  gap_iff check_76bd6ac33b75_14 e
example : tests check_76bd6ac33b75_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十八条（节选）　燃气经营许可证由燃气设施所在地设区的市燃气主管部门核发。
办理管理主体
-/
def check_bd58f25bb91e_18 : Rule := ⟨"燃气经营许可证", "燃气设施所在地设区的市燃气主管部门", .administer, "核发", false, false⟩
theorem rule_bd58f25bb91e_18 (e : Evidence) :
    review check_bd58f25bb91e_18 e = .missing ↔ gap check_bd58f25bb91e_18 e :=
  gap_iff check_bd58f25bb91e_18 e
example : tests check_bd58f25bb91e_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十五条（节选）　配置物业服务用房、业主委员会议事活动用房、物业服务经营性用房的具体标准，由设区的市人民政府制定。
制定编制主体
-/
def check_4ba1afce5484_35 : Rule := ⟨"配置物业服务用房、业主委员会议事活动用房、物业服务经营性用房的具体标准，", "设区的市人民政府", .prepare, "制定", false, false⟩
theorem rule_4ba1afce5484_35 (e : Evidence) :
    review check_4ba1afce5484_35 e = .missing ↔ gap check_4ba1afce5484_35 e :=
  gap_iff check_4ba1afce5484_35 e
example : tests check_4ba1afce5484_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十二条（节选）　在国家规定的保修期限内，物业由建设单位负责保修。
办理管理主体
-/
def check_4ba1afce5484_72 : Rule := ⟨"在国家规定的保修期限内，物业", "建设单位", .administer, "负责保修", false, false⟩
theorem rule_4ba1afce5484_72 (e : Evidence) :
    review check_4ba1afce5484_72 e = .missing ↔ gap check_4ba1afce5484_72 e :=
  gap_iff check_4ba1afce5484_72 e
example : tests check_4ba1afce5484_72 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第二十八条（节选）　社会面小场所安全风险管理的具体办法由省人民政府制定。
制定编制主体
-/
def check_b926d136596c_28 : Rule := ⟨"社会面小场所安全风险管理的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b926d136596c_28 (e : Evidence) :
    review check_b926d136596c_28 e = .missing ↔ gap check_b926d136596c_28 e :=
  gap_iff check_b926d136596c_28 e
example : tests check_b926d136596c_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十条（节选）　市级和县级生态公益林面积指标由设区的市和县（市、区）人民政府确定，
决定审批主体
-/
def check_d0f5e6a79d4f_10 : Rule := ⟨"市级和县级生态公益林面积指标", "设区的市和县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_d0f5e6a79d4f_10 (e : Evidence) :
    review check_d0f5e6a79d4f_10 e = .missing ↔ gap check_d0f5e6a79d4f_10 e :=
  gap_iff check_d0f5e6a79d4f_10 e
example : tests check_d0f5e6a79d4f_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十一条（节选）　其他地区的生态公益林建设，由有关林业行政主管部门组织。
组织实施主体
-/
def check_d0f5e6a79d4f_11 : Rule := ⟨"其他地区的生态公益林建设，", "有关林业行政主管部门", .organize, "组织", false, false⟩
theorem rule_d0f5e6a79d4f_11 (e : Evidence) :
    review check_d0f5e6a79d4f_11 e = .missing ↔ gap check_d0f5e6a79d4f_11 e :=
  gap_iff check_d0f5e6a79d4f_11 e
example : tests check_d0f5e6a79d4f_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第九条（节选）　委托司法所承担的社区矫正工作事项清单，由省社区矫正机构依法编制并动态调整。
制定编制主体
-/
def check_a6691669b07e_9 : Rule := ⟨"委托司法所承担的社区矫正工作事项清单，", "省社区矫正机构", .prepare, "编制并动态调整", true, false⟩
theorem rule_a6691669b07e_9 (e : Evidence) :
    review check_a6691669b07e_9 e = .missing ↔ gap check_a6691669b07e_9 e :=
  gap_iff check_a6691669b07e_9 e
example : tests check_a6691669b07e_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十四条（节选）　具体规定由省司法行政部门制定。
制定编制主体
-/
def check_a6691669b07e_34 : Rule := ⟨"具体规定", "省司法行政部门", .prepare, "制定", false, false⟩
theorem rule_a6691669b07e_34 (e : Evidence) :
    review check_a6691669b07e_34 e = .missing ↔ gap check_a6691669b07e_34 e :=
  gap_iff check_a6691669b07e_34 e
example : tests check_a6691669b07e_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五十一条（节选）　矫正小组成员不按照社区矫正责任书履行责任和义务的，由社区矫正机构责令改正，
责令改正主体
-/
def check_a6691669b07e_51 : Rule := ⟨"矫正小组成员不按照社区矫正责任书履行责任和义务的，", "社区矫正机构", .orderCorrection, "责令改正", false, false⟩
theorem rule_a6691669b07e_51 (e : Evidence) :
    review check_a6691669b07e_51 e = .missing ↔ gap check_a6691669b07e_51 e :=
  gap_iff check_a6691669b07e_51 e
example : tests check_a6691669b07e_51 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十四条（节选）　社区戒毒由城市街道办事处、乡镇人民政府负责实施。
办理管理主体
-/
def check_e3534dd3b7ce_34 : Rule := ⟨"社区戒毒", "城市街道办事处、乡镇人民政府", .administer, "负责实施", false, false⟩
theorem rule_e3534dd3b7ce_34 (e : Evidence) :
    review check_e3534dd3b7ce_34 e = .missing ↔ gap check_e3534dd3b7ce_34 e :=
  gap_iff check_e3534dd3b7ce_34 e
example : tests check_e3534dd3b7ce_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第二十六条（节选）　因承储企业管理不善造成地方政府储备粮损失的，由承储企业承担。
办理管理主体
-/
def check_41ab8e815aa6_26 : Rule := ⟨"因承储企业管理不善造成地方政府储备粮损失的，", "承储企业", .administer, "承担", false, false⟩
theorem rule_41ab8e815aa6_26 (e : Evidence) :
    review check_41ab8e815aa6_26 e = .missing ↔ gap check_41ab8e815aa6_26 e :=
  gap_iff check_41ab8e815aa6_26 e
example : tests check_41ab8e815aa6_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第九条（节选）　红色资源调查认定办法由省人民政府制定。
制定编制主体
-/
def check_0b778cd6cc46_9 : Rule := ⟨"红色资源调查认定办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_0b778cd6cc46_9 (e : Evidence) :
    review check_0b778cd6cc46_9 e = .missing ↔ gap check_0b778cd6cc46_9 e :=
  gap_iff check_0b778cd6cc46_9 e
example : tests check_0b778cd6cc46_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第六条（节选）　具体考核办法由省人民政府制定。
制定编制主体
-/
def check_8714c60de370_6 : Rule := ⟨"具体考核办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8714c60de370_6 (e : Evidence) :
    review check_8714c60de370_6 e = .missing ↔ gap check_8714c60de370_6 e :=
  gap_iff check_8714c60de370_6 e
example : tests check_8714c60de370_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二十三条（节选）　校企合作专项资金的管理和使用办法由县级以上地方人民政府制定。
制定编制主体
-/
def check_0b90049f13c7_23 : Rule := ⟨"校企合作专项资金的管理和使用办法", "县级以上地方人民政府", .prepare, "制定", false, false⟩
theorem rule_0b90049f13c7_23 (e : Evidence) :
    review check_0b90049f13c7_23 e = .missing ↔ gap check_0b90049f13c7_23 e :=
  gap_iff check_0b90049f13c7_23 e
example : tests check_0b90049f13c7_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第九条（节选）　行业用水定额由省有关行业主管部门制订，
制定编制主体
-/
def check_9398348b5efe_9 : Rule := ⟨"行业用水定额", "省有关行业主管部门", .prepare, "制订", false, false⟩
theorem rule_9398348b5efe_9 (e : Evidence) :
    review check_9398348b5efe_9 e = .missing ↔ gap check_9398348b5efe_9 e :=
  gap_iff check_9398348b5efe_9 e
example : tests check_9398348b5efe_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第三十五条（节选）　未作规定的，由县级以上地方人民政府计量行政部门执行。
组织实施主体
-/
def check_cd12087beec2_35 : Rule := ⟨"未作规定的，", "县级以上地方人民政府计量行政部门", .organize, "执行", false, false⟩
theorem rule_cd12087beec2_35 (e : Evidence) :
    review check_cd12087beec2_35 e = .missing ↔ gap check_cd12087beec2_35 e :=
  gap_iff check_cd12087beec2_35 e
example : tests check_cd12087beec2_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第十三条（节选）　住宅小区、住宅楼房信报箱、智能信包箱的维修和更换，保修期内由建设单位负责；
办理管理主体
-/
def check_9bfbcb0f3f29_13 : Rule := ⟨"住宅小区、住宅楼房信报箱、智能信包箱的维修和更换，保修期内", "建设单位", .administer, "负责", false, false⟩
theorem rule_9bfbcb0f3f29_13 (e : Evidence) :
    review check_9bfbcb0f3f29_13 e = .missing ↔ gap check_9bfbcb0f3f29_13 e :=
  gap_iff check_9bfbcb0f3f29_13 e
example : tests check_9bfbcb0f3f29_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第十五条（节选）　国家和省重点保护野生动物集中分布区域由省野生动物保护主管部门组织有关部门认定后公布。
组织实施主体
-/
def check_cb938474e9d3_15 : Rule := ⟨"国家和省重点保护野生动物集中分布区域", "省野生动物保护主管部门", .organize, "组织有关部门认定后公布", false, false⟩
theorem rule_cb938474e9d3_15 (e : Evidence) :
    review check_cb938474e9d3_15 e = .missing ↔ gap check_cb938474e9d3_15 e :=
  gap_iff check_cb938474e9d3_15 e
example : tests check_cb938474e9d3_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第十九条（节选）　协商不成的，由共同的上一级人民政府协调解决。
组织实施主体
-/
def check_d9f6219c5c9a_19 : Rule := ⟨"协商不成的，", "共同的上一级人民政府", .organize, "协调解决", false, false⟩
theorem rule_d9f6219c5c9a_19 (e : Evidence) :
    review check_d9f6219c5c9a_19 e = .missing ↔ gap check_d9f6219c5c9a_19 e :=
  gap_iff check_d9f6219c5c9a_19 e
example : tests check_d9f6219c5c9a_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第五条（节选）　在防汛抗洪抢险中做出显著成绩的单位和个人，由地方各级人民政府及有关部门给予奖励。
办理管理主体
-/
def check_3744af96fb70_5 : Rule := ⟨"在防汛抗洪抢险中做出显著成绩的单位和个人，", "地方各级人民政府及有关部门", .administer, "给予奖励", false, false⟩
theorem rule_3744af96fb70_5 (e : Evidence) :
    review check_3744af96fb70_5 e = .missing ↔ gap check_3744af96fb70_5 e :=
  gap_iff check_3744af96fb70_5 e
example : tests check_3744af96fb70_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第七条（节选）　国家确定的重点防洪城市的防洪规划由省人民政府批准。
决定审批主体
-/
def check_3744af96fb70_7 : Rule := ⟨"国家确定的重点防洪城市的防洪规划", "省人民政府", .decide, "批准", false, false⟩
theorem rule_3744af96fb70_7 (e : Evidence) :
    review check_3744af96fb70_7 e = .missing ↔ gap check_3744af96fb70_7 e :=
  gap_iff check_3744af96fb70_7 e
example : tests check_3744af96fb70_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十一条（节选）　省确定的重要河道以及市际边界河道的规划治导线，由省水行政主管部门拟定，
制定编制主体
-/
def check_3744af96fb70_11 : Rule := ⟨"省确定的重要河道以及市际边界河道的规划治导线，", "省水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_3744af96fb70_11 (e : Evidence) :
    review check_3744af96fb70_11 e = .missing ↔ gap check_3744af96fb70_11 e :=
  gap_iff check_3744af96fb70_11 e
example : tests check_3744af96fb70_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十一条（节选）　区域性、行业性集体协商的职工方协商代表，由区域、行业工会组织职工民主推选并公示后产生，
组织实施主体
-/
def check_7456336c1af2_41 : Rule := ⟨"区域性、行业性集体协商的职工方协商代表，", "区域、行业工会", .organize, "组织职工民主推选并公示后产生", false, false⟩
theorem rule_7456336c1af2_41 (e : Evidence) :
    review check_7456336c1af2_41 e = .missing ↔ gap check_7456336c1af2_41 e :=
  gap_iff check_7456336c1af2_41 e
example : tests check_7456336c1af2_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十三条（节选）　对做出重要贡献的非物质文化遗产代表性项目的保护单位和代表性传承人，由文化主管部门报本级人民政府核准，
决定审批主体
-/
def check_3790a84de09f_33 : Rule := ⟨"对做出重要贡献的非物质文化遗产代表性项目的保护单位和代表性传承人，", "文化主管部门报本级人民政府", .decide, "核准", false, false⟩
theorem rule_3790a84de09f_33 (e : Evidence) :
    review check_3790a84de09f_33 e = .missing ↔ gap check_3790a84de09f_33 e :=
  gap_iff check_3790a84de09f_33 e
example : tests check_3790a84de09f_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三条（节选）　纳入非税收入管理的具体项目目录，由省财政部门向社会公布。
公告发布主体
-/
def check_77baf3d05e85_3 : Rule := ⟨"纳入非税收入管理的具体项目目录，", "省财政部门", .publish, "向社会公布", false, false⟩
theorem rule_77baf3d05e85_3 (e : Evidence) :
    review check_77baf3d05e85_3 e = .missing ↔ gap check_77baf3d05e85_3 e :=
  gap_iff check_77baf3d05e85_3 e
example : tests check_77baf3d05e85_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第八条（节选）　示范区发展规划由省人民政府组织编制，
组织实施主体
-/
def check_b469cd6bb122_8 : Rule := ⟨"示范区发展规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_b469cd6bb122_8 (e : Evidence) :
    review check_b469cd6bb122_8 e = .missing ↔ gap check_b469cd6bb122_8 e :=
  gap_iff check_b469cd6bb122_8 e
example : tests check_b469cd6bb122_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
