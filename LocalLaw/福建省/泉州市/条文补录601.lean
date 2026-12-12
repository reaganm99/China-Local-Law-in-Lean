import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十四条（节选）　骑楼建筑有损毁危险的，保护责任人应当立即采取加固等抢救保护措施，并向鲤城区住建主管部门报告。
条件下的两项义务
-/
def check_b690f3e35f83_14 : Branch := ⟨.dd, "骑楼建筑有损毁危险的", "保护责任人", "立即采取加固等抢救保护措施", "向鲤城区住建主管部门报告"⟩
theorem rule_b690f3e35f83_14 (e) :
    evaluate check_b690f3e35f83_14 e = .opposed ↔ Violated check_b690f3e35f83_14 e :=
  conflict_iff _ _
example : tests check_b690f3e35f83_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第三十二条（节选）　造成他人损失的，应当赔偿损失。
分句条件义务
-/
def check_b690f3e35f83_32 : Branch := ⟨.d, "造成他人损失的", "", "赔偿损失", ""⟩
theorem rule_b690f3e35f83_32 (e) :
    evaluate check_b690f3e35f83_32 e = .opposed ↔ Violated check_b690f3e35f83_32 e :=
  conflict_iff _ _
example : tests check_b690f3e35f83_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十八条（节选）　市、县（市、区）人民政府及其有关部门应当履行依法作出的政策承诺和签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反约定。
义务与禁止
-/
def check_57af5347c9e1_48 : Branch := ⟨.db, "", "市、县（市、区）人民政府及其有关部门", "履行依法作出的政策承诺和签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反约定"⟩
theorem rule_57af5347c9e1_48 (e) :
    evaluate check_57af5347c9e1_48 e = .opposed ↔ Violated check_57af5347c9e1_48 e :=
  conflict_iff _ _
example : tests check_57af5347c9e1_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十八条（节选）　经依法批准拆除不可移动华侨历史遗存的，所在县（市、区）人民政府应当组织做好测绘、登记、摄像和文字记录等资料收集工作；
分句条件义务
-/
def check_498a603c3610_18 : Branch := ⟨.d, "经依法批准拆除不可移动华侨历史遗存的", "所在县（市、区）人民政府", "组织做好测绘、登记、摄像和文字记录等资料收集工作", ""⟩
theorem rule_498a603c3610_18 (e) :
    evaluate check_498a603c3610_18 e = .opposed ↔ Violated check_498a603c3610_18 e :=
  conflict_iff _ _
example : tests check_498a603c3610_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十一条（节选）　历史文化名城、历史文化街区保护规划涉及空间管控要求的，应当纳入同级国土空间规划，并入国土空间基础信息平台统一管理。
条件下的两项义务
-/
def check_5233eeaf1b03_11 : Branch := ⟨.dd, "历史文化名城、历史文化街区保护规划涉及空间管控要求的", "", "纳入同级国土空间规划", "入国土空间基础信息平台统一管理"⟩
theorem rule_5233eeaf1b03_11 (e) :
    evaluate check_5233eeaf1b03_11 e = .opposed ↔ Violated check_5233eeaf1b03_11 e :=
  conflict_iff _ _
example : tests check_5233eeaf1b03_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第三十一条（节选）　确需更改或者取消的，应当征求市、县（市、区）民政主管部门的意见，并依法报请批准。
条件下的两项义务
-/
def check_5233eeaf1b03_31 : Branch := ⟨.dd, "确需更改或者取消的", "", "征求市、县（市、区）民政主管部门的意见", "依法报请批准"⟩
theorem rule_5233eeaf1b03_31 (e) :
    evaluate check_5233eeaf1b03_31 e = .opposed ↔ Violated check_5233eeaf1b03_31 e :=
  conflict_iff _ _
example : tests check_5233eeaf1b03_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十五条（节选）　出让地块涉及内沟河管理范围的，市城乡规划行政主管部门应当将内沟河专项规划的相关要求，纳入项目用地规划条件；
分句条件义务
-/
def check_e0bd56d29013_15 : Branch := ⟨.d, "出让地块涉及内沟河管理范围的", "市城乡规划行政主管部门", "将内沟河专项规划的相关要求，纳入项目用地规划条件", ""⟩
theorem rule_e0bd56d29013_15 (e) :
    evaluate check_e0bd56d29013_15 e = .opposed ↔ Violated check_e0bd56d29013_15 e :=
  conflict_iff _ _
example : tests check_e0bd56d29013_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十六条（节选）　修建涉内沟河建设项目的，建设单位应当将项目区域范围内的内沟河整治工程纳入项目建设内容，同时设计、同时建设、同时投入使用。
分句条件义务
-/
def check_e0bd56d29013_16 : Branch := ⟨.d, "修建涉内沟河建设项目的", "建设单位", "将项目区域范围内的内沟河整治工程纳入项目建设内容，同时设计、同时建设、同时投入使用", ""⟩
theorem rule_e0bd56d29013_16 (e) :
    evaluate check_e0bd56d29013_16 e = .opposed ↔ Violated check_e0bd56d29013_16 e :=
  conflict_iff _ _
example : tests check_e0bd56d29013_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第六条（节选）　街道办事处（乡镇人民政府）、居（村）民委员会发现损害市容和环境卫生行为的，应当及时制止；
分句条件义务
-/
def check_b6387b71898a_6 : Branch := ⟨.d, "街道办事处（乡镇人民政府）、居（村）民委员会发现损害市容和环境卫生行为的", "", "及时制止", ""⟩
theorem rule_b6387b71898a_6 (e) :
    evaluate check_b6387b71898a_6 e = .opposed ↔ Violated check_b6387b71898a_6 e :=
  conflict_iff _ _
example : tests check_b6387b71898a_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十二条（节选）　劝阻、制止无效或者违法情节严重的，应当及时向城市管理等主管部门报告。
分句条件义务
-/
def check_b6387b71898a_12 : Branch := ⟨.d, "劝阻、制止无效或者违法情节严重的", "", "及时向城市管理等主管部门报告", ""⟩
theorem rule_b6387b71898a_12 (e) :
    evaluate check_b6387b71898a_12 e = .opposed ↔ Violated check_b6387b71898a_12 e :=
  conflict_iff _ _
example : tests check_b6387b71898a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第二十六条（节选）　因举办文化、公益及商业等活动需要临时占用城市道路的，应当经城市管理主管部门、公安机关交通管理部门同意；
分句条件义务
-/
def check_b6387b71898a_26 : Branch := ⟨.d, "因举办文化、公益及商业等活动需要临时占用城市道路的", "", "经城市管理主管部门、公安机关交通管理部门同意", ""⟩
theorem rule_b6387b71898a_26 (e) :
    evaluate check_b6387b71898a_26 e = .opposed ↔ Violated check_b6387b71898a_26 e :=
  conflict_iff _ _
example : tests check_b6387b71898a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十六条（节选）　无法按规定运送、投放的，应当委托具备法定条件的单位清理运送。
分句条件义务
-/
def check_b6387b71898a_36 : Branch := ⟨.d, "无法按规定运送、投放的", "", "委托具备法定条件的单位清理运送", ""⟩
theorem rule_b6387b71898a_36 (e) :
    evaluate check_b6387b71898a_36 e = .opposed ↔ Violated check_b6387b71898a_36 e :=
  conflict_iff _ _
example : tests check_b6387b71898a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十八条（节选）　任何单位和个人不得侵占、损坏或者擅自关闭、闲置、拆除现有的环境卫生设施，不得擅自改变环境卫生设施用地规划及设施用途。
两项禁止
-/
def check_b6387b71898a_38 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自关闭、闲置、拆除现有的环境卫生设施", "擅自改变环境卫生设施用地规划及设施用途"⟩
theorem rule_b6387b71898a_38 (e) :
    evaluate check_b6387b71898a_38 e = .opposed ↔ Violated check_b6387b71898a_38 e :=
  conflict_iff _ _
example : tests check_b6387b71898a_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第八条（节选）　未达到本市水生态环境保护规划确定的流域水环境质量改善目标要求的，县（市、区）人民政府应当编制限期达标规划；
分句条件义务
-/
def check_4a1070bdf27d_8 : Branch := ⟨.d, "未达到本市水生态环境保护规划确定的流域水环境质量改善目标要求的", "县（市、区）人民政府", "编制限期达标规划", ""⟩
theorem rule_4a1070bdf27d_8 (e) :
    evaluate check_4a1070bdf27d_8 e = .opposed ↔ Violated check_4a1070bdf27d_8 e :=
  conflict_iff _ _
example : tests check_4a1070bdf27d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第二十条（节选）　市人民政府生态环境主管部门审查同意的，应当予以公告；
分句条件义务
-/
def check_4a1070bdf27d_20 : Branch := ⟨.d, "市人民政府生态环境主管部门审查同意的", "", "予以公告", ""⟩
theorem rule_4a1070bdf27d_20 (e) :
    evaluate check_4a1070bdf27d_20 e = .opposed ↔ Violated check_4a1070bdf27d_20 e :=
  conflict_iff _ _
example : tests check_4a1070bdf27d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十三条（节选）　自然资源和规划主管部门在核发建设工程规划许可证和办理规划条件核实时，应当同步审核配建的停车泊位是否符合配建标准；
分句条件义务
-/
def check_e27151783690_13 : Branch := ⟨.d, "自然资源和规划主管部门在核发建设工程规划许可证和办理规划条件核实时", "", "同步审核配建的停车泊位是否符合配建标准", ""⟩
theorem rule_e27151783690_13 (e) :
    evaluate check_e27151783690_13 e = .opposed ↔ Violated check_e27151783690_13 e :=
  conflict_iff _ _
example : tests check_e27151783690_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第十五条（节选）　业主要求承租车位、车库的，建设单位应当予以出租。
分句条件义务
-/
def check_e27151783690_15 : Branch := ⟨.d, "业主要求承租车位、车库的", "建设单位", "予以出租", ""⟩
theorem rule_e27151783690_15 (e) :
    evaluate check_e27151783690_15 e = .opposed ↔ Violated check_e27151783690_15 e :=
  conflict_iff _ _
example : tests check_e27151783690_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十一条（节选）　保护规划经批准公布后，应当严格执行，不得擅自修改；
条件下的义务与禁止
-/
def check_65606d3832da_11 : Branch := ⟨.db, "保护规划经批准公布后", "", "严格执行", "擅自修改"⟩
theorem rule_65606d3832da_11 (e) :
    evaluate check_65606d3832da_11 e = .opposed ↔ Violated check_65606d3832da_11 e :=
  conflict_iff _ _
example : tests check_65606d3832da_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十七条（节选）　对保护规划实施前已建设的建筑物、构筑物进行整改、拆迁的，所在地县（市、区）人民政府应当依法给予补偿。
分句条件义务
-/
def check_65606d3832da_17 : Branch := ⟨.d, "对保护规划实施前已建设的建筑物、构筑物进行整改、拆迁的", "所在地县（市、区）人民政府", "依法给予补偿", ""⟩
theorem rule_65606d3832da_17 (e) :
    evaluate check_65606d3832da_17 e = .opposed ↔ Violated check_65606d3832da_17 e :=
  conflict_iff _ _
example : tests check_65606d3832da_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十一条（节选）　非国有海丝史迹的保护管理责任人对有损毁危险的海丝史迹不具备修缮能力的，当地人民政府应当给予补助或者贷款贴息等帮助；
分句条件义务
-/
def check_65606d3832da_21 : Branch := ⟨.d, "非国有海丝史迹的保护管理责任人对有损毁危险的海丝史迹不具备修缮能力的", "当地人民政府", "给予补助或者贷款贴息等帮助", ""⟩
theorem rule_65606d3832da_21 (e) :
    evaluate check_65606d3832da_21 e = .opposed ↔ Violated check_65606d3832da_21 e :=
  conflict_iff _ _
example : tests check_65606d3832da_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第八条（节选）　自然资源主管部门在向采矿权人发放采矿许可证后，应当抄送同级应急管理、林业、生态环境、住房和城乡建设、水利、城市管理、交通运输、农业农村等有关部门，并告知砂石矿山所在地乡（镇）人民政府、街道办事处。
条件下的两项义务
-/
def check_e959b7525f4b_8 : Branch := ⟨.dd, "自然资源主管部门在向采矿权人发放采矿许可证后", "", "抄送同级应急管理、林业、生态环境、住房和城乡建设、水利、城市管理、交通运输、农业农村等有关部门", "告知砂石矿山所在地乡（镇）人民政府、街道办事处"⟩
theorem rule_e959b7525f4b_8 (e) :
    evaluate check_e959b7525f4b_8 e = .opposed ↔ Violated check_e959b7525f4b_8 e :=
  conflict_iff _ _
example : tests check_e959b7525f4b_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十三条（节选）　任何单位或者个人不得将上述自用外剩余砂石擅自对外销售或者变相销售，也不得通过赠予或者以调拨、调剂等方式处置。
两项禁止
-/
def check_e959b7525f4b_13 : Branch := ⟨.bb, "", "任何单位或者个人", "将上述自用外剩余砂石擅自对外销售或者变相销售", "通过赠予或者以调拨、调剂等方式处置"⟩
theorem rule_e959b7525f4b_13 (e) :
    evaluate check_e959b7525f4b_13 e = .opposed ↔ Violated check_e959b7525f4b_13 e :=
  conflict_iff _ _
example : tests check_e959b7525f4b_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十条（节选）　对不符合公共信用信息目录要求的，应当及时退回复核处理。
分句条件义务
-/
def check_c3f7e276aea0_10 : Branch := ⟨.d, "对不符合公共信用信息目录要求的", "", "及时退回复核处理", ""⟩
theorem rule_c3f7e276aea0_10 (e) :
    evaluate check_c3f7e276aea0_10 e = .opposed ↔ Violated check_c3f7e276aea0_10 e :=
  conflict_iff _ _
example : tests check_c3f7e276aea0_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十七条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对经营主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_c3f7e276aea0_27 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对经营主体因此受到的损失予以补偿"⟩
theorem rule_c3f7e276aea0_27 (e) :
    evaluate check_c3f7e276aea0_27 e = .opposed ↔ Violated check_c3f7e276aea0_27 e :=
  conflict_iff _ _
example : tests check_c3f7e276aea0_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
