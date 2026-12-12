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

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十六条（节选）　劝阻、制止无效的，应当向乡镇人民政府、街道办事处或者当地消防救援机构报告并协助处理。
分句条件义务
-/
def check_926a84e4ae54_26 : Branch := ⟨.d, "劝阻、制止无效的", "", "向乡镇人民政府、街道办事处或者当地消防救援机构报告并协助处理", ""⟩
theorem rule_926a84e4ae54_26 (e) :
    evaluate check_926a84e4ae54_26 e = .opposed ↔ Violated check_926a84e4ae54_26 e :=
  conflict_iff _ _
example : tests check_926a84e4ae54_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十条（节选）　文物保护单位保护范围内的其他建筑内确需用火的，应当有专人看管，并落实防火措施。
条件下的两项义务
-/
def check_926a84e4ae54_30 : Branch := ⟨.dd, "文物保护单位保护范围内的其他建筑内确需用火的", "", "有专人看管", "落实防火措施"⟩
theorem rule_926a84e4ae54_30 (e) :
    evaluate check_926a84e4ae54_30 e = .opposed ↔ Violated check_926a84e4ae54_30 e :=
  conflict_iff _ _
example : tests check_926a84e4ae54_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十二条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_926a84e4ae54_32 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_926a84e4ae54_32 (e) :
    evaluate check_926a84e4ae54_32 e = .opposed ↔ Violated check_926a84e4ae54_32 e :=
  conflict_iff _ _
example : tests check_926a84e4ae54_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十一条（节选）　采取联合验收方式的，应当有国家安全机关参加。
分句条件义务
-/
def check_7d93b769f2d4_21 : Branch := ⟨.d, "采取联合验收方式的", "", "有国家安全机关参加", ""⟩
theorem rule_7d93b769f2d4_21 (e) :
    evaluate check_7d93b769f2d4_21 e = .opposed ↔ Violated check_7d93b769f2d4_21 e :=
  conflict_iff _ _
example : tests check_7d93b769f2d4_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十九条（节选）　涉及一般湿地的，应当按照管理权限，征求县级以上人民政府授权的部门的意见。
分句条件义务
-/
def check_fc7b5e9e58a3_19 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限，征求县级以上人民政府授权的部门的意见", ""⟩
theorem rule_fc7b5e9e58a3_19 (e) :
    evaluate check_fc7b5e9e58a3_19 e = .opposed ↔ Violated check_fc7b5e9e58a3_19 e :=
  conflict_iff _ _
example : tests check_fc7b5e9e58a3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第十八条（节选）　发现用户违反安全用气管理规定的，应当劝告并指导燃气用户及时改正。
分句条件义务
-/
def check_4af4c06e380b_18 : Branch := ⟨.d, "发现用户违反安全用气管理规定的", "", "劝告并指导燃气用户及时改正", ""⟩
theorem rule_4af4c06e380b_18 (e) :
    evaluate check_4af4c06e380b_18 e = .opposed ↔ Violated check_4af4c06e380b_18 e :=
  conflict_iff _ _
example : tests check_4af4c06e380b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十七条（节选）　管道燃气经营企业不得向居民及商业用户供应人工煤气，不得将充装燃气的移动式压力容器作为气源向管道供气。
两项禁止
-/
def check_4af4c06e380b_27 : Branch := ⟨.bb, "", "管道燃气经营企业", "向居民及商业用户供应人工煤气", "将充装燃气的移动式压力容器作为气源向管道供气"⟩
theorem rule_4af4c06e380b_27 (e) :
    evaluate check_4af4c06e380b_27 e = .opposed ↔ Violated check_4af4c06e380b_27 e :=
  conflict_iff _ _
example : tests check_4af4c06e380b_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十四条（节选）　对存在燃气安全事故隐患的，应当要求燃气经营企业、用户及时消除隐患；
分句条件义务
-/
def check_4af4c06e380b_44 : Branch := ⟨.d, "对存在燃气安全事故隐患的", "", "要求燃气经营企业、用户及时消除隐患", ""⟩
theorem rule_4af4c06e380b_44 (e) :
    evaluate check_4af4c06e380b_44 e = .opposed ↔ Violated check_4af4c06e380b_44 e :=
  conflict_iff _ _
example : tests check_4af4c06e380b_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第八条（节选）　新建物业出售前，建设单位应当将划定的物业服务区域向物业所在地的县级人民政府物业管理主管部门备案，并在商品房买卖合同中明示。
条件下的两项义务
-/
def check_17b1f4937134_8 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业服务区域向物业所在地的县级人民政府物业管理主管部门备案", "在商品房买卖合同中明示"⟩
theorem rule_17b1f4937134_8 (e) :
    evaluate check_17b1f4937134_8 e = .opposed ↔ Violated check_17b1f4937134_8 e :=
  conflict_iff _ _
example : tests check_17b1f4937134_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十六条（节选）　具备电动汽车充电设施安装条件的，物业服务企业应当根据业主的需求协助办理充电设施安装，不得阻挠或者收取费用。
条件下的义务与禁止
-/
def check_17b1f4937134_36 : Branch := ⟨.db, "具备电动汽车充电设施安装条件的", "物业服务企业", "根据业主的需求协助办理充电设施安装", "阻挠或者收取费用"⟩
theorem rule_17b1f4937134_36 (e) :
    evaluate check_17b1f4937134_36 e = .opposed ↔ Violated check_17b1f4937134_36 e :=
  conflict_iff _ _
example : tests check_17b1f4937134_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十七条（节选）　物业服务企业应当为业主、物业使用人的邮件投送、网约配送、家政服务等提供便利，不得无故阻止相关人员、车辆进入物业服务区域。
义务与禁止
-/
def check_17b1f4937134_37 : Branch := ⟨.db, "", "物业服务企业", "为业主、物业使用人的邮件投送、网约配送、家政服务等提供便利", "无故阻止相关人员、车辆进入物业服务区域"⟩
theorem rule_17b1f4937134_37 (e) :
    evaluate check_17b1f4937134_37 e = .opposed ↔ Violated check_17b1f4937134_37 e :=
  conflict_iff _ _
example : tests check_17b1f4937134_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十一条（节选）　举报属实的，应当按照规定给予奖励，并对举报者的相关信息予以保密。
条件下的两项义务
-/
def check_56943767deaf_31 : Branch := ⟨.dd, "举报属实的", "", "按照规定给予奖励", "对举报者的相关信息予以保密"⟩
theorem rule_56943767deaf_31 (e) :
    evaluate check_56943767deaf_31 e = .opposed ↔ Violated check_56943767deaf_31 e :=
  conflict_iff _ _
example : tests check_56943767deaf_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十二条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_56943767deaf_32 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_56943767deaf_32 (e) :
    evaluate check_56943767deaf_32 e = .opposed ↔ Violated check_56943767deaf_32 e :=
  conflict_iff _ _
example : tests check_56943767deaf_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第五十五条（节选）　排污单位委托开展污染防治设施维护、运营的，应当依法签订委托合同，明确双方权利和义务。
分句条件义务
-/
def check_56943767deaf_55 : Branch := ⟨.d, "排污单位委托开展污染防治设施维护、运营的", "", "依法签订委托合同，明确双方权利和义务", ""⟩
theorem rule_56943767deaf_55 (e) :
    evaluate check_56943767deaf_55 e = .opposed ↔ Violated check_56943767deaf_55 e :=
  conflict_iff _ _
example : tests check_56943767deaf_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十四条（节选）　因修改城乡规划给电力设施建设单位造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_4992678c1e0e_14 : Branch := ⟨.d, "因修改城乡规划给电力设施建设单位造成损失的", "", "依法给予补偿", ""⟩
theorem rule_4992678c1e0e_14 (e) :
    evaluate check_4992678c1e0e_14 e = .opposed ↔ Violated check_4992678c1e0e_14 e :=
  conflict_iff _ _
example : tests check_4992678c1e0e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十八条（节选）　发电厂、变电站、换流站等电力设施的建设需要压覆重要矿床的，建设单位应当依法办理压覆矿产资源申报登记手续；
分句条件义务
-/
def check_4992678c1e0e_18 : Branch := ⟨.d, "发电厂、变电站、换流站等电力设施的建设需要压覆重要矿床的", "建设单位", "依法办理压覆矿产资源申报登记手续", ""⟩
theorem rule_4992678c1e0e_18 (e) :
    evaluate check_4992678c1e0e_18 e = .opposed ↔ Violated check_4992678c1e0e_18 e :=
  conflict_iff _ _
example : tests check_4992678c1e0e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十九条（节选）　造成电力线路设施损毁的，开采企业应当赔偿损失。
分句条件义务
-/
def check_4992678c1e0e_19 : Branch := ⟨.d, "造成电力线路设施损毁的", "开采企业", "赔偿损失", ""⟩
theorem rule_4992678c1e0e_19 (e) :
    evaluate check_4992678c1e0e_19 e = .opposed ↔ Violated check_4992678c1e0e_19 e :=
  conflict_iff _ _
example : tests check_4992678c1e0e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十五条（节选）　电动自行车在公共场所或者道路周边停放的，应当停放在非机动车停放区域内；
分句条件义务
-/
def check_dadaa28b07cc_25 : Branch := ⟨.d, "电动自行车在公共场所或者道路周边停放的", "", "停放在非机动车停放区域内", ""⟩
theorem rule_dadaa28b07cc_25 (e) :
    evaluate check_dadaa28b07cc_25 e = .opposed ↔ Violated check_dadaa28b07cc_25 e :=
  conflict_iff _ _
example : tests check_dadaa28b07cc_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第四十三条（节选）　公安机关交通管理部门应当妥善保管被扣留的车辆，不得使用。
义务与禁止
-/
def check_dadaa28b07cc_43 : Branch := ⟨.db, "", "公安机关交通管理部门", "妥善保管被扣留的车辆", "使用"⟩
theorem rule_dadaa28b07cc_43 (e) :
    evaluate check_dadaa28b07cc_43 e = .opposed ↔ Violated check_dadaa28b07cc_43 e :=
  conflict_iff _ _
example : tests check_dadaa28b07cc_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十一条（节选）　未提供的，展会主办单位或者承办单位应当取消其参展资格。
分句条件义务
-/
def check_89a4654f3225_31 : Branch := ⟨.d, "未提供的", "展会主办单位或者承办单位", "取消其参展资格", ""⟩
theorem rule_89a4654f3225_31 (e) :
    evaluate check_89a4654f3225_31 e = .opposed ↔ Violated check_89a4654f3225_31 e :=
  conflict_iff _ _
example : tests check_89a4654f3225_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十一条（节选）　给他人造成损害的，应当赔偿损失，并采取必要的补救措施。
条件下的两项义务
-/
def check_d758c040305c_31 : Branch := ⟨.dd, "给他人造成损害的", "", "赔偿损失", "采取必要的补救措施"⟩
theorem rule_d758c040305c_31 (e) :
    evaluate check_d758c040305c_31 e = .opposed ↔ Violated check_d758c040305c_31 e :=
  conflict_iff _ _
example : tests check_d758c040305c_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十三条（节选）　建设铁路、高等级公路、工厂、水库、输油管道、输电线路和各种大型建筑物或者建筑群等工程需压覆矿床的，建设单位应当在项目批准后一个月内，向省地质矿产主管部门申报登记压覆的矿产储量。
分句条件义务
-/
def check_d758c040305c_33 : Branch := ⟨.d, "建设铁路、高等级公路、工厂、水库、输油管道、输电线路和各种大型建筑物或者建筑群等工程需压覆矿床的", "建设单位", "在项目批准后一个月内，向省地质矿产主管部门申报登记压覆的矿产储量", ""⟩
theorem rule_d758c040305c_33 (e) :
    evaluate check_d758c040305c_33 e = .opposed ↔ Violated check_d758c040305c_33 e :=
  conflict_iff _ _
example : tests check_d758c040305c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第四十三条（节选）　信用修复后，公共信用信息提供单位或者社会信用工作机构应当对原失信信息进行标注、屏蔽，并停止公示、共享；
条件下的两项义务
-/
def check_6a9c7b1d79ed_43 : Branch := ⟨.dd, "信用修复后", "公共信用信息提供单位或者社会信用工作机构", "对原失信信息进行标注、屏蔽", "停止公示、共享"⟩
theorem rule_6a9c7b1d79ed_43 (e) :
    evaluate check_6a9c7b1d79ed_43 e = .opposed ↔ Violated check_6a9c7b1d79ed_43 e :=
  conflict_iff _ _
example : tests check_6a9c7b1d79ed_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十四条（节选）　经常居所与住所不一致的，应当书面通知经常居所地乡（镇）人民政府或者街道办事处。
分句条件义务
-/
def check_71629d58bdc4_34 : Branch := ⟨.d, "经常居所与住所不一致的", "", "书面通知经常居所地乡（镇）人民政府或者街道办事处", ""⟩
theorem rule_71629d58bdc4_34 (e) :
    evaluate check_71629d58bdc4_34 e = .opposed ↔ Violated check_71629d58bdc4_34 e :=
  conflict_iff _ _
example : tests check_71629d58bdc4_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十五条（节选）　被强制隔离戒毒人员是未成年人或者生活不能自理人员的唯一抚养人、扶养人、赡养人的，做出强制隔离戒毒决定的公安机关应当书面通知其住所地乡（镇）人民政府或者街道办事处；
分句条件义务
-/
def check_71629d58bdc4_35 : Branch := ⟨.d, "被强制隔离戒毒人员是未成年人或者生活不能自理人员的唯一抚养人、扶养人、赡养人的", "做出强制隔离戒毒决定的公安机关", "书面通知其住所地乡（镇）人民政府或者街道办事处", ""⟩
theorem rule_71629d58bdc4_35 (e) :
    evaluate check_71629d58bdc4_35 e = .opposed ↔ Violated check_71629d58bdc4_35 e :=
  conflict_iff _ _
example : tests check_71629d58bdc4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第九条（节选）　离岗开展科技创新活动的科研人员辞职的，原单位应当按照在岗人员辞职的有关规定办理。
分句条件义务
-/
def check_e0be0ffad8fe_9 : Branch := ⟨.d, "离岗开展科技创新活动的科研人员辞职的", "原单位", "按照在岗人员辞职的有关规定办理", ""⟩
theorem rule_e0be0ffad8fe_9 (e) :
    evaluate check_e0be0ffad8fe_9 e = .opposed ↔ Violated check_e0be0ffad8fe_9 e :=
  conflict_iff _ _
example : tests check_e0be0ffad8fe_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十五条（节选）　确需改变捐赠用途的，应当征得捐赠人的同意，并及时反馈使用情况；
条件下的两项义务
-/
def check_ff18f64d3188_25 : Branch := ⟨.dd, "确需改变捐赠用途的", "", "征得捐赠人的同意", "及时反馈使用情况"⟩
theorem rule_ff18f64d3188_25 (e) :
    evaluate check_ff18f64d3188_25 e = .opposed ↔ Violated check_ff18f64d3188_25 e :=
  conflict_iff _ _
example : tests check_ff18f64d3188_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第二十九条（节选）　县级以上监察机关在工作中发现统计违法问题线索的，应当及时移送同级人民政府统计机构依法处理。
分句条件义务
-/
def check_53e5fc70fc1e_29 : Branch := ⟨.d, "县级以上监察机关在工作中发现统计违法问题线索的", "", "及时移送同级人民政府统计机构依法处理", ""⟩
theorem rule_53e5fc70fc1e_29 (e) :
    evaluate check_53e5fc70fc1e_29 e = .opposed ↔ Violated check_53e5fc70fc1e_29 e :=
  conflict_iff _ _
example : tests check_53e5fc70fc1e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第三十条（节选）　对实名举报的，应当将受理情况、办理结果告知举报人。
分句条件义务
-/
def check_53e5fc70fc1e_30 : Branch := ⟨.d, "对实名举报的", "", "将受理情况、办理结果告知举报人", ""⟩
theorem rule_53e5fc70fc1e_30 (e) :
    evaluate check_53e5fc70fc1e_30 e = .opposed ↔ Violated check_53e5fc70fc1e_30 e :=
  conflict_iff _ _
example : tests check_53e5fc70fc1e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十六条（节选）　建设单位组织工程竣工验收时，应当对民用建筑是否符合绿色建筑建设指标要求进行专项验收；
分句条件义务
-/
def check_604cbc00275b_16 : Branch := ⟨.d, "建设单位组织工程竣工验收时", "", "对民用建筑是否符合绿色建筑建设指标要求进行专项验收", ""⟩
theorem rule_604cbc00275b_16 (e) :
    evaluate check_604cbc00275b_16 e = .opposed ↔ Violated check_604cbc00275b_16 e :=
  conflict_iff _ _
example : tests check_604cbc00275b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第十九条（节选）　已经建成的，不得投入生产、使用。
分句条件禁止
-/
def check_97994a3462b1_19 : Branch := ⟨.b, "已经建成的", "", "投入生产、使用", ""⟩
theorem rule_97994a3462b1_19 (e) :
    evaluate check_97994a3462b1_19 e = .opposed ↔ Violated check_97994a3462b1_19 e :=
  conflict_iff _ _
example : tests check_97994a3462b1_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第二十条（节选）　固定资产投资项目投入生产、使用前，应当按照国家和省有关规定进行节能验收，编制节能验收报告并报节能主管部门存档。
分句条件义务
-/
def check_97994a3462b1_20 : Branch := ⟨.d, "固定资产投资项目投入生产、使用前", "", "按照国家和省有关规定进行节能验收，编制节能验收报告并报节能主管部门存档", ""⟩
theorem rule_97994a3462b1_20 (e) :
    evaluate check_97994a3462b1_20 e = .opposed ↔ Violated check_97994a3462b1_20 e :=
  conflict_iff _ _
example : tests check_97994a3462b1_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十四条（节选）　行政执法机关之间发生行政执法管辖争议的，应当协商解决；
分句条件义务
-/
def check_c7eb78371378_14 : Branch := ⟨.d, "行政执法机关之间发生行政执法管辖争议的", "", "协商解决", ""⟩
theorem rule_c7eb78371378_14 (e) :
    evaluate check_c7eb78371378_14 e = .opposed ↔ Violated check_c7eb78371378_14 e :=
  conflict_iff _ _
example : tests check_c7eb78371378_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第三十条（节选）　因国家利益、公共利益或者其他法定事由确需撤回、撤销或者变更的，行政执法机关应当依照法定权限和法定程序进行，并对公民、法人和其他组织因此遭受的损失依法予以补偿。
条件下的两项义务
-/
def check_c7eb78371378_30 : Branch := ⟨.dd, "因国家利益、公共利益或者其他法定事由确需撤回、撤销或者变更的", "行政执法机关", "依照法定权限和法定程序进行", "对公民、法人和其他组织因此遭受的损失依法予以补偿"⟩
theorem rule_c7eb78371378_30 (e) :
    evaluate check_c7eb78371378_30 e = .opposed ↔ Violated check_c7eb78371378_30 e :=
  conflict_iff _ _
example : tests check_c7eb78371378_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第十五条（节选）　公示期满后，公安机关应当与拟聘用辅警签订劳动合同，并约定试用期。
条件下的两项义务
-/
def check_ffd170fc038b_15 : Branch := ⟨.dd, "公示期满后", "公安机关", "与拟聘用辅警签订劳动合同", "约定试用期"⟩
theorem rule_ffd170fc038b_15 (e) :
    evaluate check_ffd170fc038b_15 e = .opposed ↔ Violated check_ffd170fc038b_15 e :=
  conflict_iff _ _
example : tests check_ffd170fc038b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第九条（节选）　未经用户同意，不得公开、泄露用户注册信息。
分句条件禁止
-/
def check_8412fa87a1a9_9 : Branch := ⟨.b, "未经用户同意", "", "公开、泄露用户注册信息", ""⟩
theorem rule_8412fa87a1a9_9 (e) :
    evaluate check_8412fa87a1a9_9 e = .opposed ↔ Violated check_8412fa87a1a9_9 e :=
  conflict_iff _ _
example : tests check_8412fa87a1a9_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十八条（节选）　计算机信息系统安全保护等级确定后，计算机信息系统运营、使用单位应当按照国家信息安全等级保护管理规范和技术标准，进行计算机信息系统建设。
分句条件义务
-/
def check_8412fa87a1a9_18 : Branch := ⟨.d, "计算机信息系统安全保护等级确定后", "计算机信息系统运营、使用单位", "按照国家信息安全等级保护管理规范和技术标准，进行计算机信息系统建设", ""⟩
theorem rule_8412fa87a1a9_18 (e) :
    evaluate check_8412fa87a1a9_18 e = .opposed ↔ Violated check_8412fa87a1a9_18 e :=
  conflict_iff _ _
example : tests check_8412fa87a1a9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十九条（节选）　测评结果不符合信息系统安全等级保护要求的，运营、使用单位应当进行整改，并重新进行等级测评。
条件下的两项义务
-/
def check_8412fa87a1a9_19 : Branch := ⟨.dd, "测评结果不符合信息系统安全等级保护要求的", "运营、使用单位", "进行整改", "重新进行等级测评"⟩
theorem rule_8412fa87a1a9_19 (e) :
    evaluate check_8412fa87a1a9_19 e = .opposed ↔ Violated check_8412fa87a1a9_19 e :=
  conflict_iff _ _
example : tests check_8412fa87a1a9_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十条（节选）　计量检定机构应当对被检单位公开国家规定的收费标准，不得超标准收费。
义务与禁止
-/
def check_e2127be64680_10 : Branch := ⟨.db, "", "计量检定机构", "对被检单位公开国家规定的收费标准", "超标准收费"⟩
theorem rule_e2127be64680_10 (e) :
    evaluate check_e2127be64680_10 e = .opposed ↔ Violated check_e2127be64680_10 e :=
  conflict_iff _ _
example : tests check_e2127be64680_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十四条（节选）　城乡改造涉及公共基础设施的，县级以上人民政府有关部门应当将通信配套设施建设纳入有关设计文件，为建设项目预留通信设施配套建设条件。
分句条件义务
-/
def check_c877cf91a0ca_14 : Branch := ⟨.d, "城乡改造涉及公共基础设施的", "县级以上人民政府有关部门", "将通信配套设施建设纳入有关设计文件，为建设项目预留通信设施配套建设条件", ""⟩
theorem rule_c877cf91a0ca_14 (e) :
    evaluate check_c877cf91a0ca_14 e = .opposed ↔ Violated check_c877cf91a0ca_14 e :=
  conflict_iff _ _
example : tests check_c877cf91a0ca_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十四条（节选）　供水、供电、供气、供暖等管线需要与通信线路等通信设施交叉、跨越、平行建设时，应当保持规定的安全间隔距离；
分句条件义务
-/
def check_c877cf91a0ca_34 : Branch := ⟨.d, "供水、供电、供气、供暖等管线需要与通信线路等通信设施交叉、跨越、平行建设时", "", "保持规定的安全间隔距离", ""⟩
theorem rule_c877cf91a0ca_34 (e) :
    evaluate check_c877cf91a0ca_34 e = .opposed ↔ Violated check_c877cf91a0ca_34 e :=
  conflict_iff _ _
example : tests check_c877cf91a0ca_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十五条（节选）　任何单位和个人不得阻碍通信车辆以及工作人员进入抢修、抢险现场或者应急处置场所，不得收取费用。
两项禁止
-/
def check_c877cf91a0ca_35 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍通信车辆以及工作人员进入抢修、抢险现场或者应急处置场所", "收取费用"⟩
theorem rule_c877cf91a0ca_35 (e) :
    evaluate check_c877cf91a0ca_35 e = .opposed ↔ Violated check_c877cf91a0ca_35 e :=
  conflict_iff _ _
example : tests check_c877cf91a0ca_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十一条（节选）　班线客运经营者取得经营许可后，应当连续提供运输服务，不得擅自暂停、终止或者转让班线运输。
条件下的义务与禁止
-/
def check_299b4f41a4cb_11 : Branch := ⟨.db, "班线客运经营者取得经营许可后", "", "连续提供运输服务", "擅自暂停、终止或者转让班线运输"⟩
theorem rule_299b4f41a4cb_11 (e) :
    evaluate check_299b4f41a4cb_11 e = .opposed ↔ Violated check_299b4f41a4cb_11 e :=
  conflict_iff _ _
example : tests check_299b4f41a4cb_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十六条（节选）　货运经营者运输不可解体的超限物品时，应当依法办理许可手续，按照规定提交不可解体物品运输方案。
分句条件义务
-/
def check_299b4f41a4cb_16 : Branch := ⟨.d, "货运经营者运输不可解体的超限物品时", "", "依法办理许可手续，按照规定提交不可解体物品运输方案", ""⟩
theorem rule_299b4f41a4cb_16 (e) :
    evaluate check_299b4f41a4cb_16 e = .opposed ↔ Violated check_299b4f41a4cb_16 e :=
  conflict_iff _ _
example : tests check_299b4f41a4cb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第二十条（节选）　从事道路货运站（场）经营、机动车维修经营和机动车驾驶员培训业务的，应当依法进行备案，并提交有关材料。
条件下的两项义务
-/
def check_299b4f41a4cb_20 : Branch := ⟨.dd, "从事道路货运站（场）经营、机动车维修经营和机动车驾驶员培训业务的", "", "依法进行备案", "提交有关材料"⟩
theorem rule_299b4f41a4cb_20 (e) :
    evaluate check_299b4f41a4cb_20 e = .opposed ↔ Violated check_299b4f41a4cb_20 e :=
  conflict_iff _ _
example : tests check_299b4f41a4cb_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第四十三条（节选）　在公路路口、高速公路服务区进行监督检查时，不得影响道路畅通。
分句条件禁止
-/
def check_299b4f41a4cb_43 : Branch := ⟨.b, "在公路路口、高速公路服务区进行监督检查时", "", "影响道路畅通", ""⟩
theorem rule_299b4f41a4cb_43 (e) :
    evaluate check_299b4f41a4cb_43 e = .opposed ↔ Violated check_299b4f41a4cb_43 e :=
  conflict_iff _ _
example : tests check_299b4f41a4cb_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十四条（节选）　任何单位和个人不得擅自拆除和迁移邮政设施，不得损毁邮政设施或者影响邮政设施的正常使用。
两项禁止
-/
def check_0a109722ec7b_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除和迁移邮政设施", "损毁邮政设施或者影响邮政设施的正常使用"⟩
theorem rule_0a109722ec7b_14 (e) :
    evaluate check_0a109722ec7b_14 e = .opposed ↔ Violated check_0a109722ec7b_14 e :=
  conflict_iff _ _
example : tests check_0a109722ec7b_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第二十七条（节选）　快递企业不得经营由邮政企业专营的信件寄递业务，不得寄递国家机关公文。
两项禁止
-/
def check_0a109722ec7b_27 : Branch := ⟨.bb, "", "快递企业", "经营由邮政企业专营的信件寄递业务", "寄递国家机关公文"⟩
theorem rule_0a109722ec7b_27 (e) :
    evaluate check_0a109722ec7b_27 e = .opposed ↔ Violated check_0a109722ec7b_27 e :=
  conflict_iff _ _
example : tests check_0a109722ec7b_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十八条（节选）　任何单位和个人不得损害地震监测设施和破坏地震观测环境，不得干扰和妨碍地震监测台站工作。
两项禁止
-/
def check_b45f786b6136_18 : Branch := ⟨.bb, "", "任何单位和个人", "损害地震监测设施和破坏地震观测环境", "干扰和妨碍地震监测台站工作"⟩
theorem rule_b45f786b6136_18 (e) :
    evaluate check_b45f786b6136_18 e = .opposed ↔ Violated check_b45f786b6136_18 e :=
  conflict_iff _ _
example : tests check_b45f786b6136_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第八条（节选）　县级以上人民政府审计部门研究提出下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会有关专门委员会、常务委员会有关工作机构的意见和建议，并将年度预算执行审计项目计划正式文本报送本级人民代表大会有关专门委员会和常务委员会有关工作机构。
条件下的两项义务
-/
def check_b4b156ea0d40_8 : Branch := ⟨.dd, "县级以上人民政府审计部门研究提出下一年度审计监督重点内容和重点项目时", "", "征求本级人民代表大会有关专门委员会、常务委员会有关工作机构的意见和建议", "将年度预算执行审计项目计划正式文本报送本级人民代表大会有关专门委员会和常务委员会有关工作机构"⟩
theorem rule_b4b156ea0d40_8 (e) :
    evaluate check_b4b156ea0d40_8 e = .opposed ↔ Violated check_b4b156ea0d40_8 e :=
  conflict_iff _ _
example : tests check_b4b156ea0d40_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十八条（节选）　无法联系其父母或者其他监护人的，应当联系未成年人救助保护机构予以安置。
分句条件义务
-/
def check_e2e5ce352c7f_28 : Branch := ⟨.d, "无法联系其父母或者其他监护人的", "", "联系未成年人救助保护机构予以安置", ""⟩
theorem rule_e2e5ce352c7f_28 (e) :
    evaluate check_e2e5ce352c7f_28 e = .opposed ↔ Violated check_e2e5ce352c7f_28 e :=
  conflict_iff _ _
example : tests check_e2e5ce352c7f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四十条（节选）　父母或者其他监护人拒不探视或者不配合改造的，所在单位、居民委员会、村民委员会应当对其批评教育，要求其改正。
分句条件义务
-/
def check_e2e5ce352c7f_40 : Branch := ⟨.d, "父母或者其他监护人拒不探视或者不配合改造的", "所在单位、居民委员会、村民委员会", "对其批评教育，要求其改正", ""⟩
theorem rule_e2e5ce352c7f_40 (e) :
    evaluate check_e2e5ce352c7f_40 e = .opposed ↔ Violated check_e2e5ce352c7f_40 e :=
  conflict_iff _ _
example : tests check_e2e5ce352c7f_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四十六条（节选）　发现未成年人可能存在犯罪行为或者遭受不法侵害的，应当立即向公安机关报告。
分句条件义务
-/
def check_e2e5ce352c7f_46 : Branch := ⟨.d, "发现未成年人可能存在犯罪行为或者遭受不法侵害的", "", "立即向公安机关报告", ""⟩
theorem rule_e2e5ce352c7f_46 (e) :
    evaluate check_e2e5ce352c7f_46 e = .opposed ↔ Violated check_e2e5ce352c7f_46 e :=
  conflict_iff _ _
example : tests check_e2e5ce352c7f_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十三条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_3b799e172a21_43 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_3b799e172a21_43 (e) :
    evaluate check_3b799e172a21_43 e = .opposed ↔ Violated check_3b799e172a21_43 e :=
  conflict_iff _ _
example : tests check_3b799e172a21_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第二十一条（节选）　食品小作坊生产加工的食品采用散装的，应当在散装食品的容器或者外包装上清晰标明食品的名称、生产日期、保质期、贮存条件、成分或者配料表、食品小作坊的名称、生产地址、联系方式、许可证编号等内容；
分句条件义务
-/
def check_e87f9fb5337d_21 : Branch := ⟨.d, "食品小作坊生产加工的食品采用散装的", "", "在散装食品的容器或者外包装上清晰标明食品的名称、生产日期、保质期、贮存条件、成分或者配料表、食品小作坊的名称、生产地址、联系方式、许可证编号等内容", ""⟩
theorem rule_e87f9fb5337d_21 (e) :
    evaluate check_e87f9fb5337d_21 e = .opposed ↔ Violated check_e87f9fb5337d_21 e :=
  conflict_iff _ _
example : tests check_e87f9fb5337d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第七条（节选）　任何单位和个人不得破坏、损坏或者非法占用、利用高速公路、高速公路用地及其附属设施，不得有影响高速公路完好、安全和畅通的行为。
两项禁止
-/
def check_bc3d1024eb4a_7 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、损坏或者非法占用、利用高速公路、高速公路用地及其附属设施", "有影响高速公路完好、安全和畅通的行为"⟩
theorem rule_bc3d1024eb4a_7 (e) :
    evaluate check_bc3d1024eb4a_7 e = .opposed ↔ Violated check_bc3d1024eb4a_7 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第九条（节选）　对未达到技术规范要求的，应当责令高速公路经营者限期整改。
分句条件义务
-/
def check_bc3d1024eb4a_9 : Branch := ⟨.d, "对未达到技术规范要求的", "", "责令高速公路经营者限期整改", ""⟩
theorem rule_bc3d1024eb4a_9 (e) :
    evaluate check_bc3d1024eb4a_9 e = .opposed ↔ Violated check_bc3d1024eb4a_9 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十九条（节选）　发现违法超限超载的，应当将车辆信息及时报告所在地县级以上人民政府交通运输主管部门或者公安机关交通管理部门依法处理。
分句条件义务
-/
def check_bc3d1024eb4a_39 : Branch := ⟨.d, "发现违法超限超载的", "", "将车辆信息及时报告所在地县级以上人民政府交通运输主管部门或者公安机关交通管理部门依法处理", ""⟩
theorem rule_bc3d1024eb4a_39 (e) :
    evaluate check_bc3d1024eb4a_39 e = .opposed ↔ Violated check_bc3d1024eb4a_39 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十八条（节选）　影响车辆安全通行的因素消除后，公安机关交通管理部门应当及时解除管制，并通知高速公路经营者恢复通行。
条件下的两项义务
-/
def check_bc3d1024eb4a_48 : Branch := ⟨.dd, "影响车辆安全通行的因素消除后", "公安机关交通管理部门", "及时解除管制", "通知高速公路经营者恢复通行"⟩
theorem rule_bc3d1024eb4a_48 (e) :
    evaluate check_bc3d1024eb4a_48 e = .opposed ↔ Violated check_bc3d1024eb4a_48 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十条（节选）　难以移动的，车辆驾驶人应当在来车方向一百五十米外设置警告标志，持续开启危险报警闪光灯并且迅速报警。
分句条件义务
-/
def check_bc3d1024eb4a_50 : Branch := ⟨.d, "难以移动的", "车辆驾驶人", "在来车方向一百五十米外设置警告标志，持续开启危险报警闪光灯并且迅速报警", ""⟩
theorem rule_bc3d1024eb4a_50 (e) :
    evaluate check_bc3d1024eb4a_50 e = .opposed ↔ Violated check_bc3d1024eb4a_50 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十一条（节选）　情形消除后，应当及时恢复中央分隔带。
分句条件义务
-/
def check_bc3d1024eb4a_51 : Branch := ⟨.d, "情形消除后", "", "及时恢复中央分隔带", ""⟩
theorem rule_bc3d1024eb4a_51 (e) :
    evaluate check_bc3d1024eb4a_51 e = .opposed ↔ Violated check_bc3d1024eb4a_51 e :=
  conflict_iff _ _
example : tests check_bc3d1024eb4a_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
