import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十二条（节选）　决定不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_650a97aa7304_22 : Clause := .duty "决定不列入常务委员会会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_650a97aa7304_22 (f : Key → Fact) :
    evaluate check_650a97aa7304_22 f = .opposed ↔ Opposed check_650a97aa7304_22 f :=
  opposed_iff _ _
example : probes check_650a97aa7304_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十七条（节选）　采取听证会形式的，应当在举行听证会的十五日前将听证会的内容、对象、时间、地点等在常务委员会门户网站或者本市的报纸上公告。
条件义务
-/
def check_650a97aa7304_37 : Clause := .duty "采取听证会形式的" "" "在举行听证会的十五日前将听证会的内容、对象、时间、地点等在常务委员会门户网站或者本市的报纸上公告"
theorem rule_650a97aa7304_37 (f : Key → Fact) :
    evaluate check_650a97aa7304_37 f = .opposed ↔ Opposed check_650a97aa7304_37 f :=
  opposed_iff _ _
example : probes check_650a97aa7304_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第五十九条（节选）　需要市人民政府说明情况或者补充材料的，市人民政府应当派有关人员到会说明情况或者提交补充材料。
条件义务
-/
def check_650a97aa7304_59 : Clause := .duty "需要市人民政府说明情况或者补充材料的" "市人民政府" "派有关人员到会说明情况或者提交补充材料"
theorem rule_650a97aa7304_59 (f : Key → Fact) :
    evaluate check_650a97aa7304_59 f = .opposed ↔ Opposed check_650a97aa7304_59 f :=
  opposed_iff _ _
example : probes check_650a97aa7304_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十五条（节选）　科技特派员派出单位应当将科技特派员在服务期间的工作表现纳入绩效考评内容，并作为其职称评聘、评先评优、晋职晋级的参考。
并列义务
-/
def check_1337f75b0e61_15 : Clause := .both "科技特派员派出单位" "将科技特派员在服务期间的工作表现纳入绩效考评内容" "作为其职称评聘、评先评优、晋职晋级的参考"
theorem rule_1337f75b0e61_15 (f : Key → Fact) :
    evaluate check_1337f75b0e61_15 f = .opposed ↔ Opposed check_1337f75b0e61_15 f :=
  opposed_iff _ _
example : probes check_1337f75b0e61_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第九条（节选）　新建停车场项目涉及使用新增建设用地的，应当在土地利用年度计划指标中优先予以安排。
条件义务
-/
def check_c885bab9d078_9 : Clause := .duty "新建停车场项目涉及使用新增建设用地的" "" "在土地利用年度计划指标中优先予以安排"
theorem rule_c885bab9d078_9 (f : Key → Fact) :
    evaluate check_c885bab9d078_9 f = .opposed ↔ Opposed check_c885bab9d078_9 f :=
  opposed_iff _ _
example : probes check_c885bab9d078_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十五条（节选）　停车场管理单位应当予以支持和配合，并提供便利。
并列义务
-/
def check_c885bab9d078_15 : Clause := .both "停车场管理单位" "予以支持和配合" "提供便利"
theorem rule_c885bab9d078_15 (f : Key → Fact) :
    evaluate check_c885bab9d078_15 f = .opposed ↔ Opposed check_c885bab9d078_15 f :=
  opposed_iff _ _
example : probes check_c885bab9d078_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十九条（节选）　确需改变的，应当报原审批机关批准。
条件义务
-/
def check_c885bab9d078_19 : Clause := .duty "确需改变的" "" "报原审批机关批准"
theorem rule_c885bab9d078_19 (f : Key → Fact) :
    evaluate check_c885bab9d078_19 f = .opposed ↔ Opposed check_c885bab9d078_19 f :=
  opposed_iff _ _
example : probes check_c885bab9d078_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第九条（节选）　附属绿地面积占建设项目用地总面积的比例未达到国家、省有关规定的，城乡规划行政主管部门不得核发建设工程规划许可证。
条件禁止
-/
def check_fb5617368fec_9 : Clause := .ban "附属绿地面积占建设项目用地总面积的比例未达到国家、省有关规定的" "城乡规划行政主管部门" "核发建设工程规划许可证"
theorem rule_fb5617368fec_9 (f : Key → Fact) :
    evaluate check_fb5617368fec_9 f = .opposed ↔ Opposed check_fb5617368fec_9 f :=
  opposed_iff _ _
example : probes check_fb5617368fec_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第十条（节选）　新栽植行道树或者新建管线、设施的，应当保证树木与管线间的距离或者采取有效防护措施。
条件义务
-/
def check_fb5617368fec_10 : Clause := .duty "新栽植行道树或者新建管线、设施的" "" "保证树木与管线间的距离或者采取有效防护措施"
theorem rule_fb5617368fec_10 (f : Key → Fact) :
    evaluate check_fb5617368fec_10 f = .opposed ↔ Opposed check_fb5617368fec_10 f :=
  opposed_iff _ _
example : probes check_fb5617368fec_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第十三条（节选）　砍伐树木或者因移植造成树木死亡的，应当在城市园林绿化行政主管部门指定的地点按三至五倍的株数补种。
条件义务
-/
def check_fb5617368fec_13 : Clause := .duty "砍伐树木或者因移植造成树木死亡的" "" "在城市园林绿化行政主管部门指定的地点按三至五倍的株数补种"
theorem rule_fb5617368fec_13 (f : Key → Fact) :
    evaluate check_fb5617368fec_13 f = .opposed ↔ Opposed check_fb5617368fec_13 f :=
  opposed_iff _ _
example : probes check_fb5617368fec_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十三条（节选）　有关单位进行清洗、修饰、整修的，建筑物、构筑物的所有者、使用者或者管理者应当予以配合。
条件义务
-/
def check_0d5594b6f57e_13 : Clause := .duty "有关单位进行清洗、修饰、整修的" "建筑物、构筑物的所有者、使用者或者管理者" "予以配合"
theorem rule_0d5594b6f57e_13 (f : Key → Fact) :
    evaluate check_0d5594b6f57e_13 f = .opposed ↔ Opposed check_0d5594b6f57e_13 f :=
  opposed_iff _ _
example : probes check_0d5594b6f57e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十四条（节选）　在建筑物外立面安装防护设施、通风空调设备、遮阳（雨）篷等以及敷设管线的，应当符合城市容貌标准。
条件义务
-/
def check_0d5594b6f57e_14 : Clause := .duty "在建筑物外立面安装防护设施、通风空调设备、遮阳（雨）篷等以及敷设管线的" "" "符合城市容貌标准"
theorem rule_0d5594b6f57e_14 (f : Key → Fact) :
    evaluate check_0d5594b6f57e_14 f = .opposed ↔ Opposed check_0d5594b6f57e_14 f :=
  opposed_iff _ _
example : probes check_0d5594b6f57e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十九条（节选）　护栏、指示牌、信号灯、标志、标线、照明、监控以及候车亭等道路公共设施出现污损、毁坏的，产权单位或者管理维护单位应当及时清洗、维修或者更换。
条件义务
-/
def check_0d5594b6f57e_19 : Clause := .duty "护栏、指示牌、信号灯、标志、标线、照明、监控以及候车亭等道路公共设施出现污损、毁坏的" "产权单位或者管理维护单位" "及时清洗、维修或者更换"
theorem rule_0d5594b6f57e_19 (f : Key → Fact) :
    evaluate check_0d5594b6f57e_19 f = .opposed ↔ Opposed check_0d5594b6f57e_19 f :=
  opposed_iff _ _
example : probes check_0d5594b6f57e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十二条（节选）　权属单位、业主或者管理单位没有能力疏通、清除的，应当委托环境卫生作业单位有偿疏通、清除。
条件义务
-/
def check_0d5594b6f57e_32 : Clause := .duty "权属单位、业主或者管理单位没有能力疏通、清除的" "" "委托环境卫生作业单位有偿疏通、清除"
theorem rule_0d5594b6f57e_32 (f : Key → Fact) :
    evaluate check_0d5594b6f57e_32 f = .opposed ↔ Opposed check_0d5594b6f57e_32 f :=
  opposed_iff _ _
example : probes check_0d5594b6f57e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十四条（节选）　从事生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当在停业或者歇业的九十日前向市容和环境卫生行政主管部门报告。
条件义务
-/
def check_0d5594b6f57e_34 : Clause := .duty "从事生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的" "" "在停业或者歇业的九十日前向市容和环境卫生行政主管部门报告"
theorem rule_0d5594b6f57e_34 (f : Key → Fact) :
    evaluate check_0d5594b6f57e_34 f = .opposed ↔ Opposed check_0d5594b6f57e_34 f :=
  opposed_iff _ _
example : probes check_0d5594b6f57e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十五条（节选）　未开展普查甄别工作的，不得作出房屋征收决定。
条件禁止
-/
def check_9db674fea313_35 : Clause := .ban "未开展普查甄别工作的" "" "作出房屋征收决定"
theorem rule_9db674fea313_35 (f : Key → Fact) :
    evaluate check_9db674fea313_35 f = .opposed ↔ Opposed check_9db674fea313_35 f :=
  opposed_iff _ _
example : probes check_9db674fea313_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第十四条（节选）　在公共交通运输工具的车身上设置户外广告设施的，不得影响车辆识别、行车安全和乘客乘坐。
条件禁止
-/
def check_2d0f699c5cce_14 : Clause := .ban "在公共交通运输工具的车身上设置户外广告设施的" "" "影响车辆识别、行车安全和乘客乘坐"
theorem rule_2d0f699c5cce_14 (f : Key → Fact) :
    evaluate check_2d0f699c5cce_14 f = .opposed ↔ Opposed check_2d0f699c5cce_14 f :=
  opposed_iff _ _
example : probes check_2d0f699c5cce_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第十六条（节选）　利用公共资源设置商业户外广告设施的，应当通过拍卖、招标等公平竞争方式有偿取得使用权。
条件义务
-/
def check_2d0f699c5cce_16 : Clause := .duty "利用公共资源设置商业户外广告设施的" "" "通过拍卖、招标等公平竞争方式有偿取得使用权"
theorem rule_2d0f699c5cce_16 (f : Key → Fact) :
    evaluate check_2d0f699c5cce_16 f = .opposed ↔ Opposed check_2d0f699c5cce_16 f :=
  opposed_iff _ _
example : probes check_2d0f699c5cce_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二十条（节选）　转让户外广告设施的，转让人与受让人应当到原登记机关办理变更登记。
条件义务
-/
def check_2d0f699c5cce_20 : Clause := .duty "转让户外广告设施的" "转让人与受让人" "到原登记机关办理变更登记"
theorem rule_2d0f699c5cce_20 (f : Key → Fact) :
    evaluate check_2d0f699c5cce_20 f = .opposed ↔ Opposed check_2d0f699c5cce_20 f :=
  opposed_iff _ _
example : probes check_2d0f699c5cce_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第三十一条（节选）　因规划调整或者公共利益需要拆除的，应当依法给予补偿。
条件义务
-/
def check_2d0f699c5cce_31 : Clause := .duty "因规划调整或者公共利益需要拆除的" "" "依法给予补偿"
theorem rule_2d0f699c5cce_31 (f : Key → Fact) :
    evaluate check_2d0f699c5cce_31 f = .opposed ↔ Opposed check_2d0f699c5cce_31 f :=
  opposed_iff _ _
example : probes check_2d0f699c5cce_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制，并向社会公布。
并列义务
-/
def check_f5323bec3bc2_24 : Clause := .both "市、县（市、区）人民政府" "建立健全文明行为促进工作目标责任制" "向社会公布"
theorem rule_f5323bec3bc2_24 (f : Key → Fact) :
    evaluate check_f5323bec3bc2_24 f = .opposed ↔ Opposed check_f5323bec3bc2_24 f :=
  opposed_iff _ _
example : probes check_f5323bec3bc2_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十二条（节选）　利用朱子文化遗存或者在朱子文化遗存的保护范围和建设控制地带内进行重大影视拍摄活动的，应当征求所在地的文化文物主管部门的意见。
条件义务
-/
def check_e2baa7a7ae66_32 : Clause := .duty "利用朱子文化遗存或者在朱子文化遗存的保护范围和建设控制地带内进行重大影视拍摄活动的" "" "征求所在地的文化文物主管部门的意见"
theorem rule_e2baa7a7ae66_32 (f : Key → Fact) :
    evaluate check_e2baa7a7ae66_32 f = .opposed ↔ Opposed check_e2baa7a7ae66_32 f :=
  opposed_iff _ _
example : probes check_e2baa7a7ae66_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第八条（节选）　自然资源、文化旅游等行政主管部门应当对河岸生态地范围内的保护对象进行调查，并登记在册。
并列义务
-/
def check_bbaf48241c89_8 : Clause := .both "自然资源、文化旅游等行政主管部门" "对河岸生态地范围内的保护对象进行调查" "登记在册"
theorem rule_bbaf48241c89_8 (f : Key → Fact) :
    evaluate check_bbaf48241c89_8 f = .opposed ↔ Opposed check_bbaf48241c89_8 f :=
  opposed_iff _ _
example : probes check_bbaf48241c89_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第二十一条（节选）　档案缺失或者不符合要求的，应当限期补充。
条件义务
-/
def check_fe51e9f285c0_21 : Clause := .duty "档案缺失或者不符合要求的" "" "限期补充"
theorem rule_fe51e9f285c0_21 (f : Key → Fact) :
    evaluate check_fe51e9f285c0_21 f = .opposed ↔ Opposed check_fe51e9f285c0_21 f :=
  opposed_iff _ _
example : probes check_fe51e9f285c0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
