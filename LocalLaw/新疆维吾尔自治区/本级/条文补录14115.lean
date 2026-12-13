import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十五条（节选）　其他有关单位的负责人、本行政区域内上级人民代表大会代表，经主席团决定，可以列席会议或者邀请列席会议。
可选行为及其限定核对
-/
def check_6407868738d0_15 : Rule :=
  ⟨"其他有关单位的负责人、本行政区域内上级人民代表大会代表，经主席团决定，", .option, none, "列席", "会议或者邀请列席会议"⟩
theorem rule_6407868738d0_15 (e : Evidence) :
    review check_6407868738d0_15 e = .fulfilled ∨ review check_6407868738d0_15 e = .exercised ∨
      review check_6407868738d0_15 e = .prohibited ↔ occurred check_6407868738d0_15 e :=
  event_iff check_6407868738d0_15 e
example : tests check_6407868738d0_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十二条（节选）　常委会组成人员应当自觉遵守廉洁从政的各项规定，
正向行为及其限定核对
-/
def check_d9ce1acfd9b9_12 : Rule :=
  ⟨"常委会组成人员", .duty, (some "自觉"), "遵守", "廉洁从政的各项规定"⟩
theorem rule_d9ce1acfd9b9_12 (e : Evidence) :
    review check_d9ce1acfd9b9_12 e = .fulfilled ∨ review check_d9ce1acfd9b9_12 e = .exercised ∨
      review check_d9ce1acfd9b9_12 e = .prohibited ↔ occurred check_d9ce1acfd9b9_12 e :=
  event_iff check_d9ce1acfd9b9_12 e
example : tests check_d9ce1acfd9b9_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十四条（节选）　州（市）、县（市、区）人大常委会讨论决定本行政区域内的重大事项，根据本规定，可以结合实际作出具体规定。
可选行为及其限定核对
-/
def check_0985764f5aa9_24 : Rule :=
  ⟨"州（市）、县（市、区）人大常委会讨论决定本行政区域内的重大事项，根据本规定，", .option, none, "结合", "实际作出具体规定"⟩
theorem rule_0985764f5aa9_24 (e : Evidence) :
    review check_0985764f5aa9_24 e = .fulfilled ∨ review check_0985764f5aa9_24 e = .exercised ∨
      review check_0985764f5aa9_24 e = .prohibited ↔ occurred check_0985764f5aa9_24 e :=
  event_iff check_0985764f5aa9_24 e
example : tests check_0985764f5aa9_24 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十九条（节选）　行政机关、司法机关应当加强对经营主体的产权保护，
正向行为及其限定核对
-/
def check_a23cba3fdac8_59 : Rule :=
  ⟨"行政机关、司法机关", .duty, none, "加强", "对经营主体的产权保护"⟩
theorem rule_a23cba3fdac8_59 (e : Evidence) :
    review check_a23cba3fdac8_59 e = .fulfilled ∨ review check_a23cba3fdac8_59 e = .exercised ∨
      review check_a23cba3fdac8_59 e = .prohibited ↔ occurred check_a23cba3fdac8_59 e :=
  event_iff check_a23cba3fdac8_59 e
example : tests check_a23cba3fdac8_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十六条（节选）　住房和城乡建设主管部门应当加强对建筑工程新型墙体材料使用情况的监督检查，
正向行为及其限定核对
-/
def check_81bfcdd69b4b_16 : Rule :=
  ⟨"住房和城乡建设主管部门", .duty, none, "加强", "对建筑工程新型墙体材料使用情况的监督检查"⟩
theorem rule_81bfcdd69b4b_16 (e : Evidence) :
    review check_81bfcdd69b4b_16 e = .fulfilled ∨ review check_81bfcdd69b4b_16 e = .exercised ∨
      review check_81bfcdd69b4b_16 e = .prohibited ↔ occurred check_81bfcdd69b4b_16 e :=
  event_iff check_81bfcdd69b4b_16 e
example : tests check_81bfcdd69b4b_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十九条（节选）　信息网络和信息系统的运营、使用单位应当建立信息安全管理制度，
正向行为及其限定核对
-/
def check_1ac8ba9c4060_39 : Rule :=
  ⟨"信息网络和信息系统的运营、使用单位", .duty, none, "建立", "信息安全管理制度"⟩
theorem rule_1ac8ba9c4060_39 (e : Evidence) :
    review check_1ac8ba9c4060_39 e = .fulfilled ∨ review check_1ac8ba9c4060_39 e = .exercised ∨
      review check_1ac8ba9c4060_39 e = .prohibited ↔ occurred check_1ac8ba9c4060_39 e :=
  event_iff check_1ac8ba9c4060_39 e
example : tests check_1ac8ba9c4060_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十二条（节选）　公共图书馆应当建立健全安全管理制度，
正向行为及其限定核对
-/
def check_31c23086a215_22 : Rule :=
  ⟨"公共图书馆", .duty, none, "建立健全", "安全管理制度"⟩
theorem rule_31c23086a215_22 (e : Evidence) :
    review check_31c23086a215_22 e = .fulfilled ∨ review check_31c23086a215_22 e = .exercised ∨
      review check_31c23086a215_22 e = .prohibited ↔ occurred check_31c23086a215_22 e :=
  event_iff check_31c23086a215_22 e
example : tests check_31c23086a215_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十二条（节选）　施工单位应当加强施工过程质量控制，
正向行为及其限定核对
-/
def check_296239ff5565_22 : Rule :=
  ⟨"施工单位", .duty, none, "加强", "施工过程质量控制"⟩
theorem rule_296239ff5565_22 (e : Evidence) :
    review check_296239ff5565_22 e = .fulfilled ∨ review check_296239ff5565_22 e = .exercised ∨
      review check_296239ff5565_22 e = .prohibited ↔ occurred check_296239ff5565_22 e :=
  event_iff check_296239ff5565_22 e
example : tests check_296239ff5565_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十九条（节选）　监理单位应当审查施工单位编制的施工组织设计和专项施工方案，
正向行为及其限定核对
-/
def check_296239ff5565_29 : Rule :=
  ⟨"监理单位", .duty, none, "审查", "施工单位编制的施工组织设计和专项施工方案"⟩
theorem rule_296239ff5565_29 (e : Evidence) :
    review check_296239ff5565_29 e = .fulfilled ∨ review check_296239ff5565_29 e = .exercised ∨
      review check_296239ff5565_29 e = .prohibited ↔ occurred check_296239ff5565_29 e :=
  event_iff check_296239ff5565_29 e
example : tests check_296239ff5565_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十条（节选）　农业机械作业应当执行国家、行业或自治区规定的作业质量标准；
正向行为及其限定核对
-/
def check_1feeab2ab626_20 : Rule :=
  ⟨"农业机械作业", .duty, none, "执行", "国家、行业或自治区规定的作业质量标准"⟩
theorem rule_1feeab2ab626_20 (e : Evidence) :
    review check_1feeab2ab626_20 e = .fulfilled ∨ review check_1feeab2ab626_20 e = .exercised ∨
      review check_1feeab2ab626_20 e = .prohibited ↔ occurred check_1feeab2ab626_20 e :=
  event_iff check_1feeab2ab626_20 e
example : tests check_1feeab2ab626_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十六条（节选）　对教师职称评审和岗位设置应当给予政策支持。
正向行为及其限定核对
-/
def check_b0c8c12349de_16 : Rule :=
  ⟨"对教师职称评审和岗位设置", .duty, none, "给予", "政策支持"⟩
theorem rule_b0c8c12349de_16 (e : Evidence) :
    review check_b0c8c12349de_16 e = .fulfilled ∨ review check_b0c8c12349de_16 e = .exercised ∨
      review check_b0c8c12349de_16 e = .prohibited ↔ occurred check_b0c8c12349de_16 e :=
  event_iff check_b0c8c12349de_16 e
example : tests check_b0c8c12349de_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第九条（节选）　新闻出版、广播电视主管部门应当组织报刊、广播、电视等媒体开展地质灾害防治宣传教育；
正向行为及其限定核对
-/
def check_0f91cdb3f4e2_9 : Rule :=
  ⟨"新闻出版、广播电视主管部门", .duty, none, "组织", "报刊、广播、电视等媒体开展地质灾害防治宣传教育"⟩
theorem rule_0f91cdb3f4e2_9 (e : Evidence) :
    review check_0f91cdb3f4e2_9 e = .fulfilled ∨ review check_0f91cdb3f4e2_9 e = .exercised ∨
      review check_0f91cdb3f4e2_9 e = .prohibited ↔ occurred check_0f91cdb3f4e2_9 e :=
  event_iff check_0f91cdb3f4e2_9 e
example : tests check_0f91cdb3f4e2_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十三条（节选）　从事地质环境监测的机构或者人员应当具备相应的能力和条件，
正向行为及其限定核对
-/
def check_5338eb723ebe_13 : Rule :=
  ⟨"从事地质环境监测的机构或者人员", .duty, none, "具备", "相应的能力和条件"⟩
theorem rule_5338eb723ebe_13 (e : Evidence) :
    review check_5338eb723ebe_13 e = .fulfilled ∨ review check_5338eb723ebe_13 e = .exercised ∨
      review check_5338eb723ebe_13 e = .prohibited ↔ occurred check_5338eb723ebe_13 e :=
  event_iff check_5338eb723ebe_13 e
example : tests check_5338eb723ebe_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十三条（节选）　县级人民政府供热主管部门应当建立供热服务质量综合评价制度，
正向行为及其限定核对
-/
def check_ce80f8961a30_33 : Rule :=
  ⟨"县级人民政府供热主管部门", .duty, none, "建立", "供热服务质量综合评价制度"⟩
theorem rule_ce80f8961a30_33 (e : Evidence) :
    review check_ce80f8961a30_33 e = .fulfilled ∨ review check_ce80f8961a30_33 e = .exercised ∨
      review check_ce80f8961a30_33 e = .prohibited ↔ occurred check_ce80f8961a30_33 e :=
  event_iff check_ce80f8961a30_33 e
example : tests check_ce80f8961a30_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十条（节选）　禁止侵犯妇女的生命权、身体权、健康权、姓名权、肖像权、名誉权、隐私权等人格权益。
禁止行为与对象同案核对
-/
def check_6f3e0f6994b1_10 : Rule :=
  ⟨"", .ban, none, "侵犯", "妇女的生命权、身体权、健康权、姓名权、肖像权、名誉权、隐私权等人格权益"⟩
theorem rule_6f3e0f6994b1_10 (e : Evidence) :
    review check_6f3e0f6994b1_10 e = .fulfilled ∨ review check_6f3e0f6994b1_10 e = .exercised ∨
      review check_6f3e0f6994b1_10 e = .prohibited ↔ occurred check_6f3e0f6994b1_10 e :=
  event_iff check_6f3e0f6994b1_10 e
example : tests check_6f3e0f6994b1_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第七条（节选）　居民委员会、村民委员会应当开展安全生产宣传教育工作，
正向行为及其限定核对
-/
def check_f852ae56985f_7 : Rule :=
  ⟨"居民委员会、村民委员会", .duty, none, "开展", "安全生产宣传教育工作"⟩
theorem rule_f852ae56985f_7 (e : Evidence) :
    review check_f852ae56985f_7 e = .fulfilled ∨ review check_f852ae56985f_7 e = .exercised ∨
      review check_f852ae56985f_7 e = .prohibited ↔ occurred check_f852ae56985f_7 e :=
  event_iff check_f852ae56985f_7 e
example : tests check_f852ae56985f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第十九条（节选）　生产经营单位应当建立安全生产风险分级管控制度，
正向行为及其限定核对
-/
def check_f852ae56985f_19 : Rule :=
  ⟨"生产经营单位", .duty, none, "建立", "安全生产风险分级管控制度"⟩
theorem rule_f852ae56985f_19 (e : Evidence) :
    review check_f852ae56985f_19 e = .fulfilled ∨ review check_f852ae56985f_19 e = .exercised ∨
      review check_f852ae56985f_19 e = .prohibited ↔ occurred check_f852ae56985f_19 e :=
  event_iff check_f852ae56985f_19 e
example : tests check_f852ae56985f_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十八条（节选）　负有安全生产监督管理职责的部门应当加强安全生产诚信制度建设，
正向行为及其限定核对
-/
def check_f852ae56985f_38 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", .duty, none, "加强", "安全生产诚信制度建设"⟩
theorem rule_f852ae56985f_38 (e : Evidence) :
    review check_f852ae56985f_38 e = .fulfilled ∨ review check_f852ae56985f_38 e = .exercised ∨
      review check_f852ae56985f_38 e = .prohibited ↔ occurred check_f852ae56985f_38 e :=
  event_iff check_f852ae56985f_38 e
example : tests check_f852ae56985f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第六条（节选）　任何单位和个人不得侵占他人科技成果，
禁止行为与对象同案核对
-/
def check_949a73e321a1_6 : Rule :=
  ⟨"任何单位和个人", .ban, none, "侵占", "他人科技成果"⟩
theorem rule_949a73e321a1_6 (e : Evidence) :
    review check_949a73e321a1_6 e = .fulfilled ∨ review check_949a73e321a1_6 e = .exercised ∨
      review check_949a73e321a1_6 e = .prohibited ↔ occurred check_949a73e321a1_6 e :=
  event_iff check_949a73e321a1_6 e
example : tests check_949a73e321a1_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十二条（节选）　自治区人民代表大会常务委员会应当加强对自治区金融工作的监督，
正向行为及其限定核对
-/
def check_6b08f83b555a_32 : Rule :=
  ⟨"自治区人民代表大会常务委员会", .duty, none, "加强", "对自治区金融工作的监督"⟩
theorem rule_6b08f83b555a_32 (e : Evidence) :
    review check_6b08f83b555a_32 e = .fulfilled ∨ review check_6b08f83b555a_32 e = .exercised ∨
      review check_6b08f83b555a_32 e = .prohibited ↔ occurred check_6b08f83b555a_32 e :=
  event_iff check_6b08f83b555a_32 e
example : tests check_6b08f83b555a_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十三条（节选）　主任会议可以组织常务委员会组成人员、专门委员会组成人员和本级人民代表大会代表，
可选行为及其限定核对
-/
def check_6b08f83b555a_73 : Rule :=
  ⟨"主任会议", .option, none, "组织", "常务委员会组成人员、专门委员会组成人员和本级人民代表大会代表"⟩
theorem rule_6b08f83b555a_73 (e : Evidence) :
    review check_6b08f83b555a_73 e = .fulfilled ∨ review check_6b08f83b555a_73 e = .exercised ∨
      review check_6b08f83b555a_73 e = .prohibited ↔ occurred check_6b08f83b555a_73 e :=
  event_iff check_6b08f83b555a_73 e
example : tests check_6b08f83b555a_73 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十四条（节选）　自治区应当完善地方金融监管体系，
正向行为及其限定核对
-/
def check_3eae60db6476_14 : Rule :=
  ⟨"自治区", .duty, none, "完善", "地方金融监管体系"⟩
theorem rule_3eae60db6476_14 (e : Evidence) :
    review check_3eae60db6476_14 e = .fulfilled ∨ review check_3eae60db6476_14 e = .exercised ∨
      review check_3eae60db6476_14 e = .prohibited ↔ occurred check_3eae60db6476_14 e :=
  event_iff check_3eae60db6476_14 e
example : tests check_3eae60db6476_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十八条（节选）　农村村民建住宅，应当符合乡（镇）国土空间规划、村庄规划，
正向行为及其限定核对
-/
def check_07312b78c923_38 : Rule :=
  ⟨"农村村民建住宅，", .duty, none, "符合", "乡（镇）国土空间规划、村庄规划"⟩
theorem rule_07312b78c923_38 (e : Evidence) :
    review check_07312b78c923_38 e = .fulfilled ∨ review check_07312b78c923_38 e = .exercised ∨
      review check_07312b78c923_38 e = .prohibited ↔ occurred check_07312b78c923_38 e :=
  event_iff check_07312b78c923_38 e
example : tests check_07312b78c923_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十条（节选）　在世界自然遗产地或者风景名胜区内的建设活动应当遵守自然遗产地保护规划和风景名胜区规划，
正向行为及其限定核对
-/
def check_751548831eca_30 : Rule :=
  ⟨"在世界自然遗产地或者风景名胜区内的建设活动", .duty, none, "遵守", "自然遗产地保护规划和风景名胜区规划"⟩
theorem rule_751548831eca_30 (e : Evidence) :
    review check_751548831eca_30 e = .fulfilled ∨ review check_751548831eca_30 e = .exercised ∨
      review check_751548831eca_30 e = .prohibited ↔ occurred check_751548831eca_30 e :=
  event_iff check_751548831eca_30 e
example : tests check_751548831eca_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十七条（节选）　各级人民政府应当建立教师表彰奖励制度，
正向行为及其限定核对
-/
def check_9ed8dc006024_17 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立", "教师表彰奖励制度"⟩
theorem rule_9ed8dc006024_17 (e : Evidence) :
    review check_9ed8dc006024_17 e = .fulfilled ∨ review check_9ed8dc006024_17 e = .exercised ∨
      review check_9ed8dc006024_17 e = .prohibited ↔ occurred check_9ed8dc006024_17 e :=
  event_iff check_9ed8dc006024_17 e
example : tests check_9ed8dc006024_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十一条（节选）　学校应当建立学生欺凌行为防控和处置机制，
正向行为及其限定核对
-/
def check_5206f77c34a1_21 : Rule :=
  ⟨"学校", .duty, none, "建立", "学生欺凌行为防控和处置机制"⟩
theorem rule_5206f77c34a1_21 (e : Evidence) :
    review check_5206f77c34a1_21 e = .fulfilled ∨ review check_5206f77c34a1_21 e = .exercised ∨
      review check_5206f77c34a1_21 e = .prohibited ↔ occurred check_5206f77c34a1_21 e :=
  event_iff check_5206f77c34a1_21 e
example : tests check_5206f77c34a1_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十三条（节选）　自治区、州（市、地）人民政府（行政公署）标准化行政主管部门应当组织对立项申请是否符合地方标准的制定范围、必要性和可行性进行立项审查。
正向行为及其限定核对
-/
def check_6faa9a96f8e2_13 : Rule :=
  ⟨"自治区、州（市、地）人民政府（行政公署）标准化行政主管部门", .duty, none, "组织", "对立项申请是否符合地方标准的制定范围、必要性和可行性进行立项审查"⟩
theorem rule_6faa9a96f8e2_13 (e : Evidence) :
    review check_6faa9a96f8e2_13 e = .fulfilled ∨ review check_6faa9a96f8e2_13 e = .exercised ∨
      review check_6faa9a96f8e2_13 e = .prohibited ↔ occurred check_6faa9a96f8e2_13 e :=
  event_iff check_6faa9a96f8e2_13 e
example : tests check_6faa9a96f8e2_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十二条（节选）　棉花专业监管仓库应当符合国家、自治区规定的条件，
正向行为及其限定核对
-/
def check_f236b964ad48_12 : Rule :=
  ⟨"棉花专业监管仓库", .duty, none, "符合", "国家、自治区规定的条件"⟩
theorem rule_f236b964ad48_12 (e : Evidence) :
    review check_f236b964ad48_12 e = .fulfilled ∨ review check_f236b964ad48_12 e = .exercised ∨
      review check_f236b964ad48_12 e = .prohibited ↔ occurred check_f236b964ad48_12 e :=
  event_iff check_f236b964ad48_12 e
example : tests check_f236b964ad48_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十七条（节选）　文化、文物、住房和城乡建设等部门应当加大各民族优秀文化遗产、传统古村落保护力度，
正向行为及其限定核对
-/
def check_8a20a2d4bd7c_27 : Rule :=
  ⟨"文化、文物、住房和城乡建设等部门", .duty, none, "加大", "各民族优秀文化遗产、传统古村落保护力度"⟩
theorem rule_8a20a2d4bd7c_27 (e : Evidence) :
    review check_8a20a2d4bd7c_27 e = .fulfilled ∨ review check_8a20a2d4bd7c_27 e = .exercised ∨
      review check_8a20a2d4bd7c_27 e = .prohibited ↔ occurred check_8a20a2d4bd7c_27 e :=
  event_iff check_8a20a2d4bd7c_27 e
example : tests check_8a20a2d4bd7c_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十八条（节选）　山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，禁止从事开山、采石、采矿、开荒等危及山体稳定的活动。
禁止行为与对象同案核对
-/
def check_4345d7e6c99b_18 : Rule :=
  ⟨"山区河道有山体滑坡、崩岸、泥石流等自然灾害的河段，", .ban, none, "从事", "开山、采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_4345d7e6c99b_18 (e : Evidence) :
    review check_4345d7e6c99b_18 e = .fulfilled ∨ review check_4345d7e6c99b_18 e = .exercised ∨
      review check_4345d7e6c99b_18 e = .prohibited ↔ occurred check_4345d7e6c99b_18 e :=
  event_iff check_4345d7e6c99b_18 e
example : tests check_4345d7e6c99b_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十二条（节选）　报刊、广播、电视、互联网等媒体以及电信业务经营者应当承担公益普法责任，
正向行为及其限定核对
-/
def check_ac328a986f09_32 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体以及电信业务经营者", .duty, none, "承担", "公益普法责任"⟩
theorem rule_ac328a986f09_32 (e : Evidence) :
    review check_ac328a986f09_32 e = .fulfilled ∨ review check_ac328a986f09_32 e = .exercised ∨
      review check_ac328a986f09_32 e = .prohibited ↔ occurred check_ac328a986f09_32 e :=
  event_iff check_ac328a986f09_32 e
example : tests check_ac328a986f09_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十七条（节选）　价格认定机构应当建立健全集体讨论制度，
正向行为及其限定核对
-/
def check_597bb242d9a8_17 : Rule :=
  ⟨"价格认定机构", .duty, none, "建立健全", "集体讨论制度"⟩
theorem rule_597bb242d9a8_17 (e : Evidence) :
    review check_597bb242d9a8_17 e = .fulfilled ∨ review check_597bb242d9a8_17 e = .exercised ∨
      review check_597bb242d9a8_17 e = .prohibited ↔ occurred check_597bb242d9a8_17 e :=
  event_iff check_597bb242d9a8_17 e
example : tests check_597bb242d9a8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第六条（节选）　任何单位和个人都应当尊重食用清真食品民族的饮食习惯；
正向行为及其限定核对
-/
def check_570a15be391c_6 : Rule :=
  ⟨"任何单位和个人都", .duty, none, "尊重", "食用清真食品民族的饮食习惯"⟩
theorem rule_570a15be391c_6 (e : Evidence) :
    review check_570a15be391c_6 e = .fulfilled ∨ review check_570a15be391c_6 e = .exercised ∨
      review check_570a15be391c_6 e = .prohibited ↔ occurred check_570a15be391c_6 e :=
  event_iff check_570a15be391c_6 e
example : tests check_570a15be391c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十条（节选）　自治区人民政府住房城乡建设主管部门应当加强自治区智慧住房管理服务平台建设，
正向行为及其限定核对
-/
def check_4ff48313a194_10 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", .duty, none, "加强", "自治区智慧住房管理服务平台建设"⟩
theorem rule_4ff48313a194_10 (e : Evidence) :
    review check_4ff48313a194_10 e = .fulfilled ∨ review check_4ff48313a194_10 e = .exercised ∨
      review check_4ff48313a194_10 e = .prohibited ↔ occurred check_4ff48313a194_10 e :=
  event_iff check_4ff48313a194_10 e
example : tests check_4ff48313a194_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第七条（节选）　兵团与其所在县、市、区行政区域的环境保护工作应当遵循区域共同治理和兵地共同治理的原则，
正向行为及其限定核对
-/
def check_b58c4cce1097_7 : Rule :=
  ⟨"兵团与其所在县、市、区行政区域的环境保护工作", .duty, none, "遵循", "区域共同治理和兵地共同治理的原则"⟩
theorem rule_b58c4cce1097_7 (e : Evidence) :
    review check_b58c4cce1097_7 e = .fulfilled ∨ review check_b58c4cce1097_7 e = .exercised ∨
      review check_b58c4cce1097_7 e = .prohibited ↔ occurred check_b58c4cce1097_7 e :=
  event_iff check_b58c4cce1097_7 e
example : tests check_b58c4cce1097_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十八条（节选）　屠宰场所应当执行国家待宰静养规定，
正向行为及其限定核对
-/
def check_fa1568400a61_18 : Rule :=
  ⟨"屠宰场所", .duty, none, "执行", "国家待宰静养规定"⟩
theorem rule_fa1568400a61_18 (e : Evidence) :
    review check_fa1568400a61_18 e = .fulfilled ∨ review check_fa1568400a61_18 e = .exercised ∨
      review check_fa1568400a61_18 e = .prohibited ↔ occurred check_fa1568400a61_18 e :=
  event_iff check_fa1568400a61_18 e
example : tests check_fa1568400a61_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第五条（节选）　勘查、开采矿产资源，应当加强水土保持、土地复垦和环境保护工作，
正向行为及其限定核对
-/
def check_262cd64c1084_5 : Rule :=
  ⟨"勘查、开采矿产资源，", .duty, none, "加强", "水土保持、土地复垦和环境保护工作"⟩
theorem rule_262cd64c1084_5 (e : Evidence) :
    review check_262cd64c1084_5 e = .fulfilled ∨ review check_262cd64c1084_5 e = .exercised ∨
      review check_262cd64c1084_5 e = .prohibited ↔ occurred check_262cd64c1084_5 e :=
  event_iff check_262cd64c1084_5 e
example : tests check_262cd64c1084_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十九条（节选）　社会信用信息的记录、采集、归集、共享、披露、查询和应用等活动，应当遵循合法、客观、正当、必要、审慎、安全的原则，
正向行为及其限定核对
-/
def check_e1a22fb29741_19 : Rule :=
  ⟨"社会信用信息的记录、采集、归集、共享、披露、查询和应用等活动，", .duty, none, "遵循", "合法、客观、正当、必要、审慎、安全的原则"⟩
theorem rule_e1a22fb29741_19 (e : Evidence) :
    review check_e1a22fb29741_19 e = .fulfilled ∨ review check_e1a22fb29741_19 e = .exercised ∨
      review check_e1a22fb29741_19 e = .prohibited ↔ occurred check_e1a22fb29741_19 e :=
  event_iff check_e1a22fb29741_19 e
example : tests check_e1a22fb29741_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十一条（节选）　各级人民政府应当加强社会科学普及人才队伍和智库建设，
正向行为及其限定核对
-/
def check_2908167ed3f8_31 : Rule :=
  ⟨"各级人民政府", .duty, none, "加强", "社会科学普及人才队伍和智库建设"⟩
theorem rule_2908167ed3f8_31 (e : Evidence) :
    review check_2908167ed3f8_31 e = .fulfilled ∨ review check_2908167ed3f8_31 e = .exercised ∨
      review check_2908167ed3f8_31 e = .prohibited ↔ occurred check_2908167ed3f8_31 e :=
  event_iff check_2908167ed3f8_31 e
example : tests check_2908167ed3f8_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十三条（节选）　科协应当推动科学技术工作者开展科学技术创新，
正向行为及其限定核对
-/
def check_ea2f880d44ee_13 : Rule :=
  ⟨"科协", .duty, none, "推动", "科学技术工作者开展科学技术创新"⟩
theorem rule_ea2f880d44ee_13 (e : Evidence) :
    review check_ea2f880d44ee_13 e = .fulfilled ∨ review check_ea2f880d44ee_13 e = .exercised ∨
      review check_ea2f880d44ee_13 e = .prohibited ↔ occurred check_ea2f880d44ee_13 e :=
  event_iff check_ea2f880d44ee_13 e
example : tests check_ea2f880d44ee_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十五条（节选）　农业、林业、畜牧、水利、农机等行政主管部门应当开展面向农牧民的科技培训，
正向行为及其限定核对
-/
def check_48693efb5448_15 : Rule :=
  ⟨"农业、林业、畜牧、水利、农机等行政主管部门", .duty, none, "开展", "面向农牧民的科技培训"⟩
theorem rule_48693efb5448_15 (e : Evidence) :
    review check_48693efb5448_15 e = .fulfilled ∨ review check_48693efb5448_15 e = .exercised ∨
      review check_48693efb5448_15 e = .prohibited ↔ occurred check_48693efb5448_15 e :=
  event_iff check_48693efb5448_15 e
example : tests check_48693efb5448_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十二条（节选）　粮食生产者、经营者对所生产、经营的粮食质量安全负责，应当严格执行粮食质量安全相关规定，
正向行为及其限定核对
-/
def check_66cf3fe83bc4_42 : Rule :=
  ⟨"粮食生产者、经营者对所生产、经营的粮食质量安全负责，", .duty, (some "严格"), "执行", "粮食质量安全相关规定"⟩
theorem rule_66cf3fe83bc4_42 (e : Evidence) :
    review check_66cf3fe83bc4_42 e = .fulfilled ∨ review check_66cf3fe83bc4_42 e = .exercised ∨
      review check_66cf3fe83bc4_42 e = .prohibited ↔ occurred check_66cf3fe83bc4_42 e :=
  event_iff check_66cf3fe83bc4_42 e
example : tests check_66cf3fe83bc4_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十二条（节选）　网络运营者应当建立健全网络信息内容发布审核监督制度，
正向行为及其限定核对
-/
def check_d5b18d4c8fee_22 : Rule :=
  ⟨"网络运营者", .duty, none, "建立健全", "网络信息内容发布审核监督制度"⟩
theorem rule_d5b18d4c8fee_22 (e : Evidence) :
    review check_d5b18d4c8fee_22 e = .fulfilled ∨ review check_d5b18d4c8fee_22 e = .exercised ∨
      review check_d5b18d4c8fee_22 e = .prohibited ↔ occurred check_d5b18d4c8fee_22 e :=
  event_iff check_d5b18d4c8fee_22 e
example : tests check_d5b18d4c8fee_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第十条（节选）　人大街道工作委员会应当加强自身建设，
正向行为及其限定核对
-/
def check_1c65f2acec7a_10 : Rule :=
  ⟨"人大街道工作委员会", .duty, none, "加强", "自身建设"⟩
theorem rule_1c65f2acec7a_10 (e : Evidence) :
    review check_1c65f2acec7a_10 e = .fulfilled ∨ review check_1c65f2acec7a_10 e = .exercised ∨
      review check_1c65f2acec7a_10 e = .prohibited ↔ occurred check_1c65f2acec7a_10 e :=
  event_iff check_1c65f2acec7a_10 e
example : tests check_1c65f2acec7a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十二条（节选）　自治区应当加强国际质量交流合作，
正向行为及其限定核对
-/
def check_a65e1a4bdf0d_12 : Rule :=
  ⟨"自治区", .duty, none, "加强", "国际质量交流合作"⟩
theorem rule_a65e1a4bdf0d_12 (e : Evidence) :
    review check_a65e1a4bdf0d_12 e = .fulfilled ∨ review check_a65e1a4bdf0d_12 e = .exercised ∨
      review check_a65e1a4bdf0d_12 e = .prohibited ↔ occurred check_a65e1a4bdf0d_12 e :=
  event_iff check_a65e1a4bdf0d_12 e
example : tests check_a65e1a4bdf0d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十条（节选）　道路运输以及道路运输相关业务经营者应当加强安全管理，
正向行为及其限定核对
-/
def check_cf90d061170f_30 : Rule :=
  ⟨"道路运输以及道路运输相关业务经营者", .duty, none, "加强", "安全管理"⟩
theorem rule_cf90d061170f_30 (e : Evidence) :
    review check_cf90d061170f_30 e = .fulfilled ∨ review check_cf90d061170f_30 e = .exercised ∨
      review check_cf90d061170f_30 e = .prohibited ↔ occurred check_cf90d061170f_30 e :=
  event_iff check_cf90d061170f_30 e
example : tests check_cf90d061170f_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十八条（节选）　邮政管理机构应当加强对邮政企业、快递企业的监督管理，
正向行为及其限定核对
-/
def check_2a37d639f7de_48 : Rule :=
  ⟨"邮政管理机构", .duty, none, "加强", "对邮政企业、快递企业的监督管理"⟩
theorem rule_2a37d639f7de_48 (e : Evidence) :
    review check_2a37d639f7de_48 e = .fulfilled ∨ review check_2a37d639f7de_48 e = .exercised ∨
      review check_2a37d639f7de_48 e = .prohibited ↔ occurred check_2a37d639f7de_48 e :=
  event_iff check_2a37d639f7de_48 e
example : tests check_2a37d639f7de_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十条（节选）　自治区野生植物行政主管部门应当建立健全野生植物监测体系，
正向行为及其限定核对
-/
def check_e2f21b789202_10 : Rule :=
  ⟨"自治区野生植物行政主管部门", .duty, none, "建立健全", "野生植物监测体系"⟩
theorem rule_e2f21b789202_10 (e : Evidence) :
    review check_e2f21b789202_10 e = .fulfilled ∨ review check_e2f21b789202_10 e = .exercised ∨
      review check_e2f21b789202_10 e = .prohibited ↔ occurred check_e2f21b789202_10 e :=
  event_iff check_e2f21b789202_10 e
example : tests check_e2f21b789202_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十七条（节选）　铁路运输企业应当加强车站、铁路沿线重点保护区域视频系统建设和维护，
正向行为及其限定核对
-/
def check_4dbc59060259_37 : Rule :=
  ⟨"铁路运输企业", .duty, none, "加强", "车站、铁路沿线重点保护区域视频系统建设和维护"⟩
theorem rule_4dbc59060259_37 (e : Evidence) :
    review check_4dbc59060259_37 e = .fulfilled ∨ review check_4dbc59060259_37 e = .exercised ∨
      review check_4dbc59060259_37 e = .prohibited ↔ occurred check_4dbc59060259_37 e :=
  event_iff check_4dbc59060259_37 e
example : tests check_4dbc59060259_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十五条（节选）　信息网络使用者在注册账号名称、设置头像和简介等时，不得使用违法信息，
禁止行为与对象同案核对
-/
def check_9f36dea8153e_15 : Rule :=
  ⟨"信息网络使用者在注册账号名称、设置头像和简介等时，", .ban, none, "使用", "违法信息"⟩
theorem rule_9f36dea8153e_15 (e : Evidence) :
    review check_9f36dea8153e_15 e = .fulfilled ∨ review check_9f36dea8153e_15 e = .exercised ∨
      review check_9f36dea8153e_15 e = .prohibited ↔ occurred check_9f36dea8153e_15 e :=
  event_iff check_9f36dea8153e_15 e
example : tests check_9f36dea8153e_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十二条（节选）　协商代表应当维护职工和用人单位合法权益，
正向行为及其限定核对
-/
def check_505ecf508649_22 : Rule :=
  ⟨"协商代表", .duty, none, "维护", "职工和用人单位合法权益"⟩
theorem rule_505ecf508649_22 (e : Evidence) :
    review check_505ecf508649_22 e = .fulfilled ∨ review check_505ecf508649_22 e = .exercised ∨
      review check_505ecf508649_22 e = .prohibited ↔ occurred check_505ecf508649_22 e :=
  event_iff check_505ecf508649_22 e
example : tests check_505ecf508649_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第四条（节选）　学校应当加强预防中小学生溺水安全教育，
正向行为及其限定核对
-/
def check_298db472d5aa_4 : Rule :=
  ⟨"学校", .duty, none, "加强", "预防中小学生溺水安全教育"⟩
theorem rule_298db472d5aa_4 (e : Evidence) :
    review check_298db472d5aa_4 e = .fulfilled ∨ review check_298db472d5aa_4 e = .exercised ∨
      review check_298db472d5aa_4 e = .prohibited ↔ occurred check_298db472d5aa_4 e :=
  event_iff check_298db472d5aa_4 e
example : tests check_298db472d5aa_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十条（节选）　国家机关、人民团体、社会组织、企业事业单位、村民委员会、居民委员会、学校和家庭等应当加强对未成年人的理想信念教育，
正向行为及其限定核对
-/
def check_6ebf0ceac28a_20 : Rule :=
  ⟨"国家机关、人民团体、社会组织、企业事业单位、村民委员会、居民委员会、学校和家庭等", .duty, none, "加强", "对未成年人的理想信念教育"⟩
theorem rule_6ebf0ceac28a_20 (e : Evidence) :
    review check_6ebf0ceac28a_20 e = .fulfilled ∨ review check_6ebf0ceac28a_20 e = .exercised ∨
      review check_6ebf0ceac28a_20 e = .prohibited ↔ occurred check_6ebf0ceac28a_20 e :=
  event_iff check_6ebf0ceac28a_20 e
example : tests check_6ebf0ceac28a_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
