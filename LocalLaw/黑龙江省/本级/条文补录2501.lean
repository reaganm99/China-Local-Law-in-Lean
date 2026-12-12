import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十三条（节选）　专利服务中介机构及其工作人员应当依法开展中介服务，
行动合法性核对
-/
def check_5798946539f6_13 : Rule := ⟨"专利服务中介机构及其工作人员", .lawful, "依法", "开展中介服务"⟩
theorem rule_5798946539f6_13 (e : Evidence) :
    review check_5798946539f6_13 e = .met ↔ fulfilled check_5798946539f6_13 e :=
  met_iff check_5798946539f6_13 e
example : tests check_5798946539f6_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十一条（节选）　省人民代表大会专门委员会、常务委员会工作机构应当认真研究省人民代表大会代表提出的立法议案和意见、建议，
办理程度核对
-/
def check_56ec4f7d4708_31 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作机构", .quality, "认真", "研究省人民代表大会代表提出的立法议案和意见、建议"⟩
theorem rule_56ec4f7d4708_31 (e : Evidence) :
    review check_56ec4f7d4708_31 e = .met ↔ fulfilled check_56ec4f7d4708_31 e :=
  met_iff check_56ec4f7d4708_31 e
example : tests check_56ec4f7d4708_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第十四条（节选）　常务委员会会议举行时，常务委员会组成人员应当认真审议各项议案、报告和其他议题，
办理程度核对
-/
def check_f951edc41cab_14 : Rule := ⟨"常务委员会会议举行时，常务委员会组成人员", .quality, "认真", "审议各项议案、报告和其他议题"⟩
theorem rule_f951edc41cab_14 (e : Evidence) :
    review check_f951edc41cab_14 e = .met ↔ fulfilled check_f951edc41cab_14 e :=
  met_iff check_f951edc41cab_14 e
example : tests check_f951edc41cab_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第十九条（节选）　参加专门委员会的常务委员会组成人员，应当积极参加专门委员会的工作，
办理程度核对
-/
def check_f951edc41cab_19 : Rule := ⟨"参加专门委员会的常务委员会组成人员，", .quality, "积极", "参加专门委员会的工作"⟩
theorem rule_f951edc41cab_19 (e : Evidence) :
    review check_f951edc41cab_19 e = .met ↔ fulfilled check_f951edc41cab_19 e :=
  met_iff check_f951edc41cab_19 e
example : tests check_f951edc41cab_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_7e6495edd671_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_7e6495edd671_5 (e : Evidence) :
    review check_7e6495edd671_5 e = .met ↔ fulfilled check_7e6495edd671_5 e :=
  met_iff check_7e6495edd671_5 e
example : tests check_7e6495edd671_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十九条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_812790524f39_29 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_812790524f39_29 (e : Evidence) :
    review check_812790524f39_29 e = .met ↔ fulfilled check_812790524f39_29 e :=
  met_iff check_812790524f39_29 e
example : tests check_812790524f39_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十五条（节选）　由于市场主体非自身的原因导致未办理相关证照，县级以上人民政府及其派出机构和有关部门应当依法依规予以补办。
行动合法性核对
-/
def check_d525f3e32ae3_45 : Rule := ⟨"由于市场主体非自身的原因导致未办理相关证照，县级以上人民政府及其派出机构和有关部门", .lawful, "依法依规", "予以补办"⟩
theorem rule_d525f3e32ae3_45 (e : Evidence) :
    review check_d525f3e32ae3_45 e = .met ↔ fulfilled check_d525f3e32ae3_45 e :=
  met_iff check_d525f3e32ae3_45 e
example : tests check_d525f3e32ae3_45 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十条（节选）　各级人民政府和有关部门、市场主体应当依法履行生效的判决、裁定、行政复议决定、仲裁裁决和调解书等法律文书确定的义务。
行动合法性核对
-/
def check_d525f3e32ae3_80 : Rule := ⟨"各级人民政府和有关部门、市场主体", .lawful, "依法", "履行生效的判决、裁定、行政复议决定、仲裁裁决和调解书等法律文书确定的义务"⟩
theorem rule_d525f3e32ae3_80 (e : Evidence) :
    review check_d525f3e32ae3_80 e = .met ↔ fulfilled check_d525f3e32ae3_80 e :=
  met_iff check_d525f3e32ae3_80 e
example : tests check_d525f3e32ae3_80 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第七条（节选）　对物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人应当依法予以配合，
行动合法性核对
-/
def check_e2ed5c52b1e0_7 : Rule := ⟨"对物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_e2ed5c52b1e0_7 (e : Evidence) :
    review check_e2ed5c52b1e0_7 e = .met ↔ fulfilled check_e2ed5c52b1e0_7 e :=
  met_iff check_e2ed5c52b1e0_7 e
example : tests check_e2ed5c52b1e0_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第十条（节选）　县级以上人民政府及其有关部门编制涉旅规划时，应当合理预留旅游业发展空间，
办理程度核对
-/
def check_1d49744e4d96_10 : Rule := ⟨"县级以上人民政府及其有关部门编制涉旅规划时，", .quality, "合理", "预留旅游业发展空间"⟩
theorem rule_1d49744e4d96_10 (e : Evidence) :
    review check_1d49744e4d96_10 e = .met ↔ fulfilled check_1d49744e4d96_10 e :=
  met_iff check_1d49744e4d96_10 e
example : tests check_1d49744e4d96_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第四十五条（节选）　农村集体经济组织应当按照要求提供相关资料，
行动与明示依据核对
-/
def check_dfdb2f762c2a_45 : Rule := ⟨"农村集体经济组织", .reference, "按照要求", "提供相关资料"⟩
theorem rule_dfdb2f762c2a_45 (e : Evidence) :
    review check_dfdb2f762c2a_45 e = .met ↔ fulfilled check_dfdb2f762c2a_45 e :=
  met_iff check_dfdb2f762c2a_45 e
example : tests check_dfdb2f762c2a_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十二条（节选）　职工、城乡居民应当依法参加基本医疗保险，
行动合法性核对
-/
def check_afcbd31cdcbd_12 : Rule := ⟨"职工、城乡居民", .lawful, "依法", "参加基本医疗保险"⟩
theorem rule_afcbd31cdcbd_12 (e : Evidence) :
    review check_afcbd31cdcbd_12 e = .met ↔ fulfilled check_afcbd31cdcbd_12 e :=
  met_iff check_afcbd31cdcbd_12 e
example : tests check_afcbd31cdcbd_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十七条（节选）　县级以上人民政府民政部门、救助管理机构和妇女联合会应当积极协调有关部门、单位，
办理程度核对
-/
def check_b1f945b5241f_37 : Rule := ⟨"县级以上人民政府民政部门、救助管理机构和妇女联合会", .quality, "积极", "协调有关部门、单位"⟩
theorem rule_b1f945b5241f_37 (e : Evidence) :
    review check_b1f945b5241f_37 e = .met ↔ fulfilled check_b1f945b5241f_37 e :=
  met_iff check_b1f945b5241f_37 e
example : tests check_b1f945b5241f_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十三条（节选）　新区管委会应当严格保护滨水岸线风貌，
办理程度核对
-/
def check_f25e31399f35_33 : Rule := ⟨"新区管委会", .quality, "严格", "保护滨水岸线风貌"⟩
theorem rule_f25e31399f35_33 (e : Evidence) :
    review check_f25e31399f35_33 e = .met ↔ fulfilled check_f25e31399f35_33 e :=
  met_iff check_f25e31399f35_33 e
example : tests check_f25e31399f35_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十一条（节选）　新区管委会制定涉及市场主体权益的行业规划、产业政策和其他规范性文件，应当充分征求、合理采纳有关市场主体的意见和建议。
办理程度核对
-/
def check_f25e31399f35_51 : Rule := ⟨"新区管委会制定涉及市场主体权益的行业规划、产业政策和其他规范性文件，", .quality, "充分", "征求、合理采纳有关市场主体的意见和建议"⟩
theorem rule_f25e31399f35_51 (e : Evidence) :
    review check_f25e31399f35_51 e = .met ↔ fulfilled check_f25e31399f35_51 e :=
  met_iff check_f25e31399f35_51 e
example : tests check_f25e31399f35_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十六条（节选）　图书、电子音像出版，以及影视制作、发行、放映机构应当依法开展哲学社会科学普及作品的出版、制作、发行、放映工作。
行动合法性核对
-/
def check_0f36afe8b8b3_26 : Rule := ⟨"图书、电子音像出版，以及影视制作、发行、放映机构", .lawful, "依法", "开展哲学社会科学普及作品的出版、制作、发行、放映工作"⟩
theorem rule_0f36afe8b8b3_26 (e : Evidence) :
    review check_0f36afe8b8b3_26 e = .met ↔ fulfilled check_0f36afe8b8b3_26 e :=
  met_iff check_0f36afe8b8b3_26 e
example : tests check_0f36afe8b8b3_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十四条（节选）　市（地）、县（市）人民政府（行署）应当严格执行国土空间规划和土地利用年度计划，
办理程度核对
-/
def check_c35184502caf_14 : Rule := ⟨"市（地）、县（市）人民政府（行署）", .quality, "严格", "执行国土空间规划和土地利用年度计划"⟩
theorem rule_c35184502caf_14 (e : Evidence) :
    review check_c35184502caf_14 e = .met ↔ fulfilled check_c35184502caf_14 e :=
  met_iff check_c35184502caf_14 e
example : tests check_c35184502caf_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十八条（节选）　开发项目应当依法实行建设工程监理制度。
行动合法性核对
-/
def check_cd1a5c8936f2_18 : Rule := ⟨"开发项目", .lawful, "依法", "实行建设工程监理制度"⟩
theorem rule_cd1a5c8936f2_18 (e : Evidence) :
    review check_cd1a5c8936f2_18 e = .met ↔ fulfilled check_cd1a5c8936f2_18 e :=
  met_iff check_cd1a5c8936f2_18 e
example : tests check_cd1a5c8936f2_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十二条（节选）　合同双方当事人应当严格履行合同，
办理程度核对
-/
def check_cd1a5c8936f2_22 : Rule := ⟨"合同双方当事人", .quality, "严格", "履行合同"⟩
theorem rule_cd1a5c8936f2_22 (e : Evidence) :
    review check_cd1a5c8936f2_22 e = .met ↔ fulfilled check_cd1a5c8936f2_22 e :=
  met_iff check_cd1a5c8936f2_22 e
example : tests check_cd1a5c8936f2_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十八条（节选）　设区的市级人民政府和县级人民政府应当积极推进棚户区改造，
办理程度核对
-/
def check_97badc8bd6e7_28 : Rule := ⟨"设区的市级人民政府和县级人民政府", .quality, "积极", "推进棚户区改造"⟩
theorem rule_97badc8bd6e7_28 (e : Evidence) :
    review check_97badc8bd6e7_28 e = .met ↔ fulfilled check_97badc8bd6e7_28 e :=
  met_iff check_97badc8bd6e7_28 e
example : tests check_97badc8bd6e7_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第三条（节选）　县级以上气象主管机构和有关部门所属的气象台站（以下简称气象台站），应当充分发挥其先进设备和技术优势，
办理程度核对
-/
def check_7e0b5c96dda3_3 : Rule := ⟨"县级以上气象主管机构和有关部门所属的气象台站（以下简称气象台站），", .quality, "充分", "发挥其先进设备和技术优势"⟩
theorem rule_7e0b5c96dda3_3 (e : Evidence) :
    review check_7e0b5c96dda3_3 e = .met ↔ fulfilled check_7e0b5c96dda3_3 e :=
  met_iff check_7e0b5c96dda3_3 e
example : tests check_7e0b5c96dda3_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十七条（节选）　县级以上农作物种子管理部门应当依据国家有关规定组织田间现场鉴定。
行动与明示依据核对
-/
def check_9c206fe880b5_17 : Rule := ⟨"县级以上农作物种子管理部门", .reference, "依据国家有关规定", "组织田间现场鉴定"⟩
theorem rule_9c206fe880b5_17 (e : Evidence) :
    review check_9c206fe880b5_17 e = .met ↔ fulfilled check_9c206fe880b5_17 e :=
  met_iff check_9c206fe880b5_17 e
example : tests check_9c206fe880b5_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第七条（节选）　老年人的子女以及其他负有赡养义务的人，应当依法履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
行动合法性核对
-/
def check_fce799a30c2e_7 : Rule := ⟨"老年人的子女以及其他负有赡养义务的人，", .lawful, "依法", "履行对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_fce799a30c2e_7 (e : Evidence) :
    review check_fce799a30c2e_7 e = .met ↔ fulfilled check_fce799a30c2e_7 e :=
  met_iff check_fce799a30c2e_7 e
example : tests check_fce799a30c2e_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十八条（节选）　开展居家和社区养老服务活动的组织和个人，应当依法办理登记。
行动合法性核对
-/
def check_fce799a30c2e_18 : Rule := ⟨"开展居家和社区养老服务活动的组织和个人，", .lawful, "依法", "办理登记"⟩
theorem rule_fce799a30c2e_18 (e : Evidence) :
    review check_fce799a30c2e_18 e = .met ↔ fulfilled check_fce799a30c2e_18 e :=
  met_iff check_fce799a30c2e_18 e
example : tests check_fce799a30c2e_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十六条（节选）　招标人应当依法提出招标项目、制定招标计划、完备项目招标条件，
行动合法性核对
-/
def check_ad3088d52116_16 : Rule := ⟨"招标人", .lawful, "依法", "提出招标项目、制定招标计划、完备项目招标条件"⟩
theorem rule_ad3088d52116_16 (e : Evidence) :
    review check_ad3088d52116_16 e = .met ↔ fulfilled check_ad3088d52116_16 e :=
  met_iff check_ad3088d52116_16 e
example : tests check_ad3088d52116_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当积极开展志愿服务宣传活动，
办理程度核对
-/
def check_73d48fc7b4ed_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展志愿服务宣传活动"⟩
theorem rule_73d48fc7b4ed_8 (e : Evidence) :
    review check_73d48fc7b4ed_8 e = .met ↔ fulfilled check_73d48fc7b4ed_8 e :=
  met_iff check_73d48fc7b4ed_8 e
example : tests check_73d48fc7b4ed_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十一条（节选）　生产经营单位应当科学管理、民主管理、守法经营，
办理程度核对
-/
def check_199f3cada03f_11 : Rule := ⟨"生产经营单位", .quality, "科学", "管理、民主管理、守法经营"⟩
theorem rule_199f3cada03f_11 (e : Evidence) :
    review check_199f3cada03f_11 e = .met ↔ fulfilled check_199f3cada03f_11 e :=
  met_iff check_199f3cada03f_11 e
example : tests check_199f3cada03f_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第九条（节选）　生父母对其非婚生子女、继父母对其抚养的继子女、养父母对其养子女、离婚父母对其婚生子女在十八周岁前应当依法履行监护职责和抚养义务。
行动合法性核对
-/
def check_8e306630cda0_9 : Rule := ⟨"生父母对其非婚生子女、继父母对其抚养的继子女、养父母对其养子女、离婚父母对其婚生子女在十八周岁前", .lawful, "依法", "履行监护职责和抚养义务"⟩
theorem rule_8e306630cda0_9 (e : Evidence) :
    review check_8e306630cda0_9 e = .met ↔ fulfilled check_8e306630cda0_9 e :=
  met_iff check_8e306630cda0_9 e
example : tests check_8e306630cda0_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十八条（节选）　学校和教师应当严格执行国家课程方案和课程标准，
办理程度核对
-/
def check_8e306630cda0_18 : Rule := ⟨"学校和教师", .quality, "严格", "执行国家课程方案和课程标准"⟩
theorem rule_8e306630cda0_18 (e : Evidence) :
    review check_8e306630cda0_18 e = .met ↔ fulfilled check_8e306630cda0_18 e :=
  met_iff check_8e306630cda0_18 e
example : tests check_8e306630cda0_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十条（节选）　机关、群团组织、国有企业事业单位应当积极推进电子档案管理信息系统建设，
办理程度核对
-/
def check_ed81c7c294a7_40 : Rule := ⟨"机关、群团组织、国有企业事业单位", .quality, "积极", "推进电子档案管理信息系统建设"⟩
theorem rule_ed81c7c294a7_40 (e : Evidence) :
    review check_ed81c7c294a7_40 e = .met ↔ fulfilled check_ed81c7c294a7_40 e :=
  met_iff check_ed81c7c294a7_40 e
example : tests check_ed81c7c294a7_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十四条（节选）　森林防火区内的工矿企业以及其他作业点，应当按照规定配备必要的防火设施、器材，
行动与明示依据核对
-/
def check_ca5fde6b4452_24 : Rule := ⟨"森林防火区内的工矿企业以及其他作业点，", .reference, "按照规定", "配备必要的防火设施、器材"⟩
theorem rule_ca5fde6b4452_24 (e : Evidence) :
    review check_ca5fde6b4452_24 e = .met ↔ fulfilled check_ca5fde6b4452_24 e :=
  met_iff check_ca5fde6b4452_24 e
example : tests check_ca5fde6b4452_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十六条（节选）　人民法院应当严格落实立案登记制度，
办理程度核对
-/
def check_ed5cd00fb3b2_76 : Rule := ⟨"人民法院", .quality, "严格", "落实立案登记制度"⟩
theorem rule_ed5cd00fb3b2_76 (e : Evidence) :
    review check_ed5cd00fb3b2_76 e = .met ↔ fulfilled check_ed5cd00fb3b2_76 e :=
  met_iff check_ed5cd00fb3b2_76 e
example : tests check_ed5cd00fb3b2_76 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第八条（节选）　县级以上气象主管机构所属的气象台站，应当充分利用技术装备和科技创新成果，
办理程度核对
-/
def check_c50aadf5543a_8 : Rule := ⟨"县级以上气象主管机构所属的气象台站，", .quality, "充分", "利用技术装备和科技创新成果"⟩
theorem rule_c50aadf5543a_8 (e : Evidence) :
    review check_c50aadf5543a_8 e = .met ↔ fulfilled check_c50aadf5543a_8 e :=
  met_iff check_c50aadf5543a_8 e
example : tests check_c50aadf5543a_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十六条（节选）　水利工程管理单位必须严格执行批准的防洪方案和防洪调度计划，
办理程度核对
-/
def check_8db6c6f9919e_26 : Rule := ⟨"水利工程管理单位", .quality, "严格", "执行批准的防洪方案和防洪调度计划"⟩
theorem rule_8db6c6f9919e_26 (e : Evidence) :
    review check_8db6c6f9919e_26 e = .met ↔ fulfilled check_8db6c6f9919e_26 e :=
  met_iff check_8db6c6f9919e_26 e
example : tests check_8db6c6f9919e_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三条（节选）　水污染防治应当优先保护饮用水水源，
行动优先性核对
-/
def check_2c25f6946a96_3 : Rule := ⟨"水污染防治", .priority, "优先", "保护饮用水水源"⟩
theorem rule_2c25f6946a96_3 (e : Evidence) :
    review check_2c25f6946a96_3 e = .met ↔ fulfilled check_2c25f6946a96_3 e :=
  met_iff check_2c25f6946a96_3 e
example : tests check_2c25f6946a96_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十四条（节选）　跨行政区域的江河上下游、左右岸和湖泊、水库周边县级以上人民政府应当依法建立联合协调和定期会商机制，
行动合法性核对
-/
def check_2c25f6946a96_14 : Rule := ⟨"跨行政区域的江河上下游、左右岸和湖泊、水库周边县级以上人民政府", .lawful, "依法", "建立联合协调和定期会商机制"⟩
theorem rule_2c25f6946a96_14 (e : Evidence) :
    review check_2c25f6946a96_14 e = .met ↔ fulfilled check_2c25f6946a96_14 e :=
  met_iff check_2c25f6946a96_14 e
example : tests check_2c25f6946a96_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四条（节选）　消费者协会应当依法开展保护消费者合法权益的活动，
行动合法性核对
-/
def check_5f56872ff003_4 : Rule := ⟨"消费者协会", .lawful, "依法", "开展保护消费者合法权益的活动"⟩
theorem rule_5f56872ff003_4 (e : Evidence) :
    review check_5f56872ff003_4 e = .met ↔ fulfilled check_5f56872ff003_4 e :=
  met_iff check_5f56872ff003_4 e
example : tests check_5f56872ff003_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十一条（节选）　消费者协会应当认真履行保护消费者合法权益的职责，
办理程度核对
-/
def check_5f56872ff003_51 : Rule := ⟨"消费者协会", .quality, "认真", "履行保护消费者合法权益的职责"⟩
theorem rule_5f56872ff003_51 (e : Evidence) :
    review check_5f56872ff003_51 e = .met ↔ fulfilled check_5f56872ff003_51 e :=
  met_iff check_5f56872ff003_51 e
example : tests check_5f56872ff003_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十九条（节选）　消防救援机构统一组织和指挥火灾现场扑救，应当优先保障遇险人员的生命安全。
行动优先性核对
-/
def check_b3b514684164_39 : Rule := ⟨"消防救援机构统一组织和指挥火灾现场扑救，", .priority, "优先", "保障遇险人员的生命安全"⟩
theorem rule_b3b514684164_39 (e : Evidence) :
    review check_b3b514684164_39 e = .met ↔ fulfilled check_b3b514684164_39 e :=
  met_iff check_b3b514684164_39 e
example : tests check_b3b514684164_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第六条（节选）　申请生产、经营清真食品的单位和个人应当依法办理相关证照。
行动合法性核对
-/
def check_08b29f66ad82_6 : Rule := ⟨"申请生产、经营清真食品的单位和个人", .lawful, "依法", "办理相关证照"⟩
theorem rule_08b29f66ad82_6 (e : Evidence) :
    review check_08b29f66ad82_6 e = .met ↔ fulfilled check_08b29f66ad82_6 e :=
  met_iff check_08b29f66ad82_6 e
example : tests check_08b29f66ad82_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第十三条（节选）　各级红十字会应当依法参与、推动献血工作。
行动合法性核对
-/
def check_0bad8bc0616e_13 : Rule := ⟨"各级红十字会", .lawful, "依法", "参与、推动献血工作"⟩
theorem rule_0bad8bc0616e_13 (e : Evidence) :
    review check_0bad8bc0616e_13 e = .met ↔ fulfilled check_0bad8bc0616e_13 e :=
  met_iff check_0bad8bc0616e_13 e
example : tests check_0bad8bc0616e_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第八条（节选）　已有的110千伏以下架空输电线路，应当逐步改造成电力电缆。
办理程度核对
-/
def check_6609f2a8cf6b_8 : Rule := ⟨"已有的110千伏以下架空输电线路，", .quality, "逐步", "改造成电力电缆"⟩
theorem rule_6609f2a8cf6b_8 (e : Evidence) :
    review check_6609f2a8cf6b_8 e = .met ↔ fulfilled check_6609f2a8cf6b_8 e :=
  met_iff check_6609f2a8cf6b_8 e
example : tests check_6609f2a8cf6b_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十二条（节选）　电力设施建设项目应当依法进行环境影响评价。
行动合法性核对
-/
def check_6609f2a8cf6b_12 : Rule := ⟨"电力设施建设项目", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_6609f2a8cf6b_12 (e : Evidence) :
    review check_6609f2a8cf6b_12 e = .met ↔ fulfilled check_6609f2a8cf6b_12 e :=
  met_iff check_6609f2a8cf6b_12 e
example : tests check_6609f2a8cf6b_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十九条（节选）　油气勘探开发单位应当依法对油田勘探开发以来造成的生态破坏逐年进行生态恢复。
行动合法性核对
-/
def check_e1b3c5ba3ab0_29 : Rule := ⟨"油气勘探开发单位", .lawful, "依法", "对油田勘探开发以来造成的生态破坏逐年进行生态恢复"⟩
theorem rule_e1b3c5ba3ab0_29 (e : Evidence) :
    review check_e1b3c5ba3ab0_29 e = .met ↔ fulfilled check_e1b3c5ba3ab0_29 e :=
  met_iff check_e1b3c5ba3ab0_29 e
example : tests check_e1b3c5ba3ab0_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十一条（节选）　油气勘探开发单位车辆在草原上行驶时，应当严格遵守有关法律、法规的规定，
办理程度核对
-/
def check_e1b3c5ba3ab0_31 : Rule := ⟨"油气勘探开发单位车辆在草原上行驶时，", .quality, "严格", "遵守有关法律、法规的规定"⟩
theorem rule_e1b3c5ba3ab0_31 (e : Evidence) :
    review check_e1b3c5ba3ab0_31 e = .met ↔ fulfilled check_e1b3c5ba3ab0_31 e :=
  met_iff check_e1b3c5ba3ab0_31 e
example : tests check_e1b3c5ba3ab0_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第三条（节选）　开采矿产资源必须依法缴纳资源税和矿产资源补偿费。
行动合法性核对
-/
def check_0ec45ceee83f_3 : Rule := ⟨"开采矿产资源", .lawful, "依法", "缴纳资源税和矿产资源补偿费"⟩
theorem rule_0ec45ceee83f_3 (e : Evidence) :
    review check_0ec45ceee83f_3 e = .met ↔ fulfilled check_0ec45ceee83f_3 e :=
  met_iff check_0ec45ceee83f_3 e
example : tests check_0ec45ceee83f_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会等组织应当依照各自工作职责做好预防和化解纠纷工作。
行动与明示依据核对
-/
def check_982cf178c284_16 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、工商业联合会等组织", .reference, "依照各自工作职责", "做好预防和化解纠纷工作"⟩
theorem rule_982cf178c284_16 (e : Evidence) :
    review check_982cf178c284_16 e = .met ↔ fulfilled check_982cf178c284_16 e :=
  met_iff check_982cf178c284_16 e
example : tests check_982cf178c284_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第二十六条（节选）　在农村进行危旧房屋改造时，对符合条件的老年人住房应当优先安排改造。
行动优先性核对
-/
def check_73a0691bbe17_26 : Rule := ⟨"在农村进行危旧房屋改造时，对符合条件的老年人住房", .priority, "优先", "安排改造"⟩
theorem rule_73a0691bbe17_26 (e : Evidence) :
    review check_73a0691bbe17_26 e = .met ↔ fulfilled check_73a0691bbe17_26 e :=
  met_iff check_73a0691bbe17_26 e
example : tests check_73a0691bbe17_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十四条（节选）　对已经沙化的耕地，应当依法进行治理。
行动合法性核对
-/
def check_cb770fcd9e39_44 : Rule := ⟨"对已经沙化的耕地，", .lawful, "依法", "进行治理"⟩
theorem rule_cb770fcd9e39_44 (e : Evidence) :
    review check_cb770fcd9e39_44 e = .met ↔ fulfilled check_cb770fcd9e39_44 e :=
  met_iff check_cb770fcd9e39_44 e
example : tests check_cb770fcd9e39_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十四条（节选）　管委会应当统一协调有关部门，
办理程度核对
-/
def check_dbb87c3a9025_14 : Rule := ⟨"管委会", .quality, "统一", "协调有关部门"⟩
theorem rule_dbb87c3a9025_14 (e : Evidence) :
    review check_dbb87c3a9025_14 e = .met ↔ fulfilled check_dbb87c3a9025_14 e :=
  met_iff check_dbb87c3a9025_14 e
example : tests check_dbb87c3a9025_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第二十五条（节选）　公民、法人和其他组织自建道路，应当按照国家标准设置交通标志、标线等交通安全设施。
行动与明示依据核对
-/
def check_d3f68cd1e21b_25 : Rule := ⟨"公民、法人和其他组织自建道路，", .reference, "按照国家标准", "设置交通标志、标线等交通安全设施"⟩
theorem rule_d3f68cd1e21b_25 (e : Evidence) :
    review check_d3f68cd1e21b_25 e = .met ↔ fulfilled check_d3f68cd1e21b_25 e :=
  met_iff check_d3f68cd1e21b_25 e
example : tests check_d3f68cd1e21b_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十九条（节选）　省人民政府和沙化土地所在地区人民政府、有关部门及单位，应当合理配置水资源，
办理程度核对
-/
def check_f772b2d3d01d_29 : Rule := ⟨"省人民政府和沙化土地所在地区人民政府、有关部门及单位，", .quality, "合理", "配置水资源"⟩
theorem rule_f772b2d3d01d_29 (e : Evidence) :
    review check_f772b2d3d01d_29 e = .met ↔ fulfilled check_f772b2d3d01d_29 e :=
  met_iff check_f772b2d3d01d_29 e
example : tests check_f772b2d3d01d_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十七条（节选）　沙化土地上生态公益林地的保护费用,应当逐步纳入国家、省、市和县级森林生态效益补偿基金。
办理程度核对
-/
def check_f772b2d3d01d_37 : Rule := ⟨"沙化土地上生态公益林地的保护费用,", .quality, "逐步", "纳入国家、省、市和县级森林生态效益补偿基金"⟩
theorem rule_f772b2d3d01d_37 (e : Evidence) :
    review check_f772b2d3d01d_37 e = .met ↔ fulfilled check_f772b2d3d01d_37 e :=
  met_iff check_f772b2d3d01d_37 e
example : tests check_f772b2d3d01d_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第二条（节选）　本省行政区域内的企业和实行企业化管理的事业单位（以下统称用人单位）应当依法建立集体合同制度。
行动合法性核对
-/
def check_13379cd1c1cf_2 : Rule := ⟨"本省行政区域内的企业和实行企业化管理的事业单位（以下统称用人单位）", .lawful, "依法", "建立集体合同制度"⟩
theorem rule_13379cd1c1cf_2 (e : Evidence) :
    review check_13379cd1c1cf_2 e = .met ↔ fulfilled check_13379cd1c1cf_2 e :=
  met_iff check_13379cd1c1cf_2 e
example : tests check_13379cd1c1cf_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第七条（节选）　各级人民代表大会、县级以上人民代表大会常务委员会开展预算审查监督工作，应当充分听取人大代表和社会各界意见建议，
办理程度核对
-/
def check_8cc466d56f62_7 : Rule := ⟨"各级人民代表大会、县级以上人民代表大会常务委员会开展预算审查监督工作，", .quality, "充分", "听取人大代表和社会各界意见建议"⟩
theorem rule_8cc466d56f62_7 (e : Evidence) :
    review check_8cc466d56f62_7 e = .met ↔ fulfilled check_8cc466d56f62_7 e :=
  met_iff check_8cc466d56f62_7 e
example : tests check_8cc466d56f62_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第五十三条（节选）　县级以上人民政府应当严格保护、合理利用现有林地；
办理程度核对
-/
def check_66727f392d76_53 : Rule := ⟨"县级以上人民政府", .quality, "严格", "保护、合理利用现有林地"⟩
theorem rule_66727f392d76_53 (e : Evidence) :
    review check_66727f392d76_53 e = .met ↔ fulfilled check_66727f392d76_53 e :=
  met_iff check_66727f392d76_53 e
example : tests check_66727f392d76_53 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
