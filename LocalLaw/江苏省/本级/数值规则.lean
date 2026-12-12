import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文
第十四条　承办单位应当在规定的办理期限内办结诉求事项并答复诉求人，诉求人明确表示不需要答复或者无法联系诉求人的除外。承办单位应当按照规定将办理结果反馈热线工作机构。
法律、法规、部门规章以及国家有关规定对办理期限已有规定的，依照其规定执行。承办单位应当自收到服务表单之日起两个工作日内，将办理期限告知诉求人。
法律、法规、部门规章以及国家有关规定对办理期限没有规定的，咨询类诉求事项的办理期限为收到服务表单之日起三个工作日；求助、投诉、举报、建议类诉求事项的办理期限为收到服务表单之日起五个工作日，需要现场踏勘核实的，办理期限为收到服务表单之日起十个工作日。异议审核期间不计入办理期限。
适用前款规定的办理期限办理的诉求事项，承办单位因诉求事项办理难度大等情形无法按期办结的，应当在办理期限内向热线工作机构申请延长期限。热线工作机构同意延长期限的，承办单位应当向诉求人说明办理进度以及延长期限的理由和依据。延长期限申请不得超过两次，每次延长期限不得超过办理期限。
期限余量 · 「自收到服务表单之日起两个工作日内」
-/
def left_ff8081819cf9f6cf019db47a527155ef := remaining .workday 2
theorem rule_ff8081819cf9f6cf019db47a527155ef (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019db47a527155ef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081819cf9f6cf019db47a527155ef .workday 1, left_ff8081819cf9f6cf019db47a527155ef .workday 2, left_ff8081819cf9f6cf019db47a527155ef .workday 3, left_ff8081819cf9f6cf019db47a527155ef .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文
第三十九条　房地产开发企业应当自开发建设的商品房竣工验收合格之日起六十日内申请房屋所有权首次登记，并将登记结果及时通知购房人。房地产开发企业将不动产转移登记申请材料交购房人的，视为房地产开发企业同意与购房人共同申请转移登记。
期限余量 · 「自开发建设的商品房竣工验收合格之日起六十日内」
-/
def left_ff808081752b7d430176d16987b1575d := remaining .day 60
theorem rule_ff808081752b7d430176d16987b1575d (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176d16987b1575d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808081752b7d430176d16987b1575d .day 59, left_ff808081752b7d430176d16987b1575d .day 60, left_ff808081752b7d430176d16987b1575d .day 61, left_ff808081752b7d430176d16987b1575d .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文
第二十六条　专业技术人员接受继续教育的权利受到侵害时，有权向本单位上级主管部门或者人力资源社会保障部门提出申诉，接受申诉的部门应当在接到申诉书之日起三十日内作出处理决定，并答复申诉人。
期限余量 · 「三十日内」
-/
def left_ff8081817cbae136017ccb241c28512c := remaining .day 30
theorem rule_ff8081817cbae136017ccb241c28512c (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccb241c28512c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cbae136017ccb241c28512c .day 29, left_ff8081817cbae136017ccb241c28512c .day 30, left_ff8081817cbae136017ccb241c28512c .day 31, left_ff8081817cbae136017ccb241c28512c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文
第三十条　专利行政管理部门查处专利违法行为收集证据时，在证据可能灭失或者以后难以取得的情况下，经专利行政管理部门负责人批准，可以对证据先行登记保存，并应当在七日内作出处理决定。经登记保存的证据，任何单位和个人不得销毁或者转移。
期限余量 · 「七日内」
-/
def left_ff808181927f127601953c25f04220cd := remaining .day 7
theorem rule_ff808181927f127601953c25f04220cd (used : Nat) :
    (∃ r : Int, left_ff808181927f127601953c25f04220cd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f127601953c25f04220cd .day 6, left_ff808181927f127601953c25f04220cd .day 7, left_ff808181927f127601953c25f04220cd .day 8, left_ff808181927f127601953c25f04220cd .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文
第七十四条　违反本条例第十八条第一款规定，经考核取得医师资格的中医（专长）医师超出注册的执业范围从事医疗活动的，由县级以上地方人民政府中医药主管部门责令暂停六个月以上一年以下执业活动，并处一万元以上三万元以下罚款；情节严重的，吊销执业证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081749157b201749a06ea2403e4 := inBand 1000000 3000000
theorem rule_ff808081749157b201749a06ea2403e4 (fen : Nat) :
    fine_ff808081749157b201749a06ea2403e4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081749157b201749a06ea2403e4 999999, fine_ff808081749157b201749a06ea2403e4 1000000, fine_ff808081749157b201749a06ea2403e4 3000000, fine_ff808081749157b201749a06ea2403e4 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文
第二十六条　学校应当自伤害事故处理结束之日起三十日内将事故处理结果书面向其所在地教育行政等部门报告；重大学生伤害事故的处理结果，学校所在地教育行政等部门应当自伤害事故处理结束之日起十五日内向同级人民政府和上一级部门报告。
期限余量 · 「自伤害事故处理结束之日起三十日内」
-/
def left_ff808181927f0e7b01967b7c829d4888 := remaining .day 30
theorem rule_ff808181927f0e7b01967b7c829d4888 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967b7c829d4888 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01967b7c829d4888 .day 29, left_ff808181927f0e7b01967b7c829d4888 .day 30, left_ff808181927f0e7b01967b7c829d4888 .day 31, left_ff808181927f0e7b01967b7c829d4888 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文
第三十三条　违反本条例规定，有下列行为之一的，由管理机构责令改正，造成经济损失的，责令赔偿损失，可以并处罚款：
（一）修坟立碑的，责令限期迁出，恢复地形原貌，处以一千元以上五千元以下罚款；
（二）擅自在核心景区从事商业经营活动的，处以二十元以上二百元以下罚款；
（三）在禁火区内吸烟的，处以二十元以上一百元以下罚款，焚烧树叶、荒草、垃圾或者在禁火区内动用明火的，处以五十元以上五百元以下罚款；造成后果的，处以一千元以上五千元以下罚款，构成犯罪的，依法追究刑事责任。
对在风景区内违法从事建设活动等违反本条例规定的其他行为，由管理机构或者有关部门依照国务院《风景名胜区条例》等相关法律、法规进行处罚。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def fine_4028abcc61277793016127c5ee8606be := inBand 2000 10000
theorem rule_4028abcc61277793016127c5ee8606be (fen : Nat) :
    fine_4028abcc61277793016127c5ee8606be fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (fine_4028abcc61277793016127c5ee8606be 1999, fine_4028abcc61277793016127c5ee8606be 2000, fine_4028abcc61277793016127c5ee8606be 10000, fine_4028abcc61277793016127c5ee8606be 10001) =
    (false, true, true, false) := by decide

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文
第三十六条　交通运输主管部门及其交通建设工程监督机构根据职责开展监督检查，应当及时向建设单位提出书面监督意见。
建设单位应当按照书面监督意见的要求，对存在的问题进行整改，并自收到书面监督意见之日起十五日内将整改情况书面反馈给交通建设工程监督机构。
期限余量 · 「自收到书面监督意见之日起十五日内」
-/
def left_ff808181842c27da018431e3551f0fda := remaining .day 15
theorem rule_ff808181842c27da018431e3551f0fda (used : Nat) :
    (∃ r : Int, left_ff808181842c27da018431e3551f0fda .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c27da018431e3551f0fda .day 14, left_ff808181842c27da018431e3551f0fda .day 15, left_ff808181842c27da018431e3551f0fda .day 16, left_ff808181842c27da018431e3551f0fda .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文
第四十三条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
托育机构中有虐待婴幼儿行为的，其直接负责的主管人员和其他直接责任人员终身不得从事婴幼儿照护服务；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817cbae136017cc5c625bc3449 := inBand 5000000 10000000
theorem rule_ff8081817cbae136017cc5c625bc3449 (fen : Nat) :
    fine_ff8081817cbae136017cc5c625bc3449 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817cbae136017cc5c625bc3449 4999999, fine_ff8081817cbae136017cc5c625bc3449 5000000, fine_ff8081817cbae136017cc5c625bc3449 10000000, fine_ff8081817cbae136017cc5c625bc3449 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文
第六十二条　有关专门委员会和常务委员会有关工作机构应当汇总整理常务委员会组成人员在审议专项工作报告、执法检查报告和开展专题询问时提出的意见，在闭会后十五日内起草形成常务委员会审议意见，经主任会议讨论通过后，交由有关机关研究处理。
期限余量 · 「十五日内」
-/
def left_ff80818182d99bf60182edb71e8c2d2e := remaining .day 15
theorem rule_ff80818182d99bf60182edb71e8c2d2e (used : Nat) :
    (∃ r : Int, left_ff80818182d99bf60182edb71e8c2d2e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818182d99bf60182edb71e8c2d2e .day 14, left_ff80818182d99bf60182edb71e8c2d2e .day 15, left_ff80818182d99bf60182edb71e8c2d2e .day 16, left_ff80818182d99bf60182edb71e8c2d2e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文
第三十六条　经人民调解委员会调解达成调解协议的，自调解协议生效之日起三十日内，双方当事人可以共同向人民调解委员会所在地基层人民法院申请司法确认。但不属于人民法院司法确认受理范围的除外。
经司法确认的人民调解协议，一方当事人拒绝履行或者未全部履行的，对方当事人可以申请人民法院强制执行。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_4028abcc61277793016127c3ed8004d6 := remaining .day 30
theorem rule_4028abcc61277793016127c3ed8004d6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c3ed8004d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c3ed8004d6 .day 29, left_4028abcc61277793016127c3ed8004d6 .day 30, left_4028abcc61277793016127c3ed8004d6 .day 31, left_4028abcc61277793016127c3ed8004d6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文
第十七条　治安保卫重点单位应当设置或者明确治安保卫机构，配备与治安保卫任务相适应的专职治安保卫管理人员和保安员（以下统称治安保卫人员）。
治安保卫非重点单位应当根据内部治安保卫工作需要，设置或者明确治安保卫机构，配备专职或者兼职治安保卫管理人员；不设机构的，应当配备专职或者兼职治安保卫管理人员。其中，大中型企业应当配备专职治安保卫管理人员和保安员。
治安保卫重点单位应当将治安保卫机构和人员的设置、配备、变更情况，自设置、配备或者变更之日起三十日内报主管公安机关备案。
期限余量 · 「自设置、配备或者变更之日起三十日内」
-/
def left_ff8081817cbae136017ccb329e8d52e1 := remaining .day 30
theorem rule_ff8081817cbae136017ccb329e8d52e1 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccb329e8d52e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cbae136017ccb329e8d52e1 .day 29, left_ff8081817cbae136017ccb329e8d52e1 .day 30, left_ff8081817cbae136017ccb329e8d52e1 .day 31, left_ff8081817cbae136017ccb329e8d52e1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文
第二十八条　违反本条例规定，企业有下列情形之一的，由人力资源社会保障部门责令其限期改正;逾期不改正的，处以三千元以上三万元以下罚款，并可以对企业法定代表人或者主要负责人以及其他责任人员处以五百元以上二千元以下罚款：
（一）拒绝召开职工代表大会的；
（二）对职工代表大会依法作出的决议，应当执行而拒不执行的；
（三）阻挠职工代表大会代表、职工董事和职工监事依法履行职责的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80808174a08a160174bf44d58f1141 := inBand 300000 3000000
theorem rule_ff80808174a08a160174bf44d58f1141 (fen : Nat) :
    fine_ff80808174a08a160174bf44d58f1141 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80808174a08a160174bf44d58f1141 299999, fine_ff80808174a08a160174bf44d58f1141 300000, fine_ff80808174a08a160174bf44d58f1141 3000000, fine_ff80808174a08a160174bf44d58f1141 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文
第十七条　县级以上地方人民政府应当建立健全人才培养、选拔评价、激励保障机制，通过政策和资金扶持吸引高层次人才创新创业，支持市场主体与高等院校、研究开发机构联合培养高层次人才。
县级以上地方人民政府有关部门应当提供人才引进、落户、交流、评价、培训、择业指导、教育咨询等便利化专业服务，落实高层次人才引进促进政策。
有条件的地方，可以为外籍高层次人才出入境通关、停留居留和工作学习生活提供便利。通过“外国人工作、居留单一窗口”办理工作许可和居留许可的，应当在七个工作日内一次办结。
期限余量 · 「七个工作日内」
-/
def left_ff80808175265dd40176d06319b1472d := remaining .workday 7
theorem rule_ff80808175265dd40176d06319b1472d (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176d06319b1472d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808175265dd40176d06319b1472d .workday 6, left_ff80808175265dd40176d06319b1472d .workday 7, left_ff80808175265dd40176d06319b1472d .workday 8, left_ff80808175265dd40176d06319b1472d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文
第三十二条　对根据国家和省有关规定制定的涉及市场主体的产业、税费、融资、人才等优惠政策，行政机关应当编制办事指南并自发布之日起三个工作日内在一体化在线政务服务平台集中公开。
行政机关应当建立涉企政策辅导机制，通过宣传、解读和接受咨询等多种形式，在法律咨询、市场信息、风险防范以及融资等方面给予帮助和服务，及时研究解决政策落实中的具体问题。
期限余量 · 「自发布之日起三个工作日内」
-/
def left_ff80808172b5fee80172f8e26e281c28 := remaining .workday 3
theorem rule_ff80808172b5fee80172f8e26e281c28 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172f8e26e281c28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808172b5fee80172f8e26e281c28 .workday 2, left_ff80808172b5fee80172f8e26e281c28 .workday 3, left_ff80808172b5fee80172f8e26e281c28 .workday 4, left_ff80808172b5fee80172f8e26e281c28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文
第二十八条　华侨投资者可以就投资的相关事项，直接或者通过侨务主管部门、侨联、华侨投资者团体向当地人民政府和有关部门提出建议、意见。
华侨投资者合法权益受到损害的，可以向当地侨务等部门、侨联投诉。
当地人民政府和侨务等部门、侨联应当受理，并在十个工作日内回复办理情况，办理难度较大的应当在三十个工作日内回复。法律、法规对办理时限另有规定的，从其规定。
期限余量 · 「三十个工作日内」
-/
def left_4028abcc61277793016127d0e6c91094 := remaining .workday 30
theorem rule_4028abcc61277793016127d0e6c91094 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d0e6c91094 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc61277793016127d0e6c91094 .workday 29, left_4028abcc61277793016127d0e6c91094 .workday 30, left_4028abcc61277793016127d0e6c91094 .workday 31, left_4028abcc61277793016127d0e6c91094 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文
第二十七条　台湾同胞投资企业协会和台湾同胞投资者可以就台湾同胞投资的相关事项，向当地人民政府、台湾事务办事机构提出建议、意见或者投诉。当地人民政府、台湾事务办事机构应当受理并在五个工作日内回复办理情况，办理难度较大的应当在十五个工作日内回复。
期限余量 · 「十五个工作日内」
-/
def left_ff808181927f0e7b01967b799f2e4856 := remaining .workday 15
theorem rule_ff808181927f0e7b01967b799f2e4856 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967b799f2e4856 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f0e7b01967b799f2e4856 .workday 14, left_ff808181927f0e7b01967b799f2e4856 .workday 15, left_ff808181927f0e7b01967b799f2e4856 .workday 16, left_ff808181927f0e7b01967b799f2e4856 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文
第二十七条　国家机关收到信访事项后，能够当场答复是否受理的，应当当场书面答复；不能当场答复的，应当自收到信访事项之日起七个工作日内书面告知信访人。
期限余量 · 「自收到信访事项之日起七个工作日内」
-/
def left_ff8081817b63b679017b76003ac82279 := remaining .workday 7
theorem rule_ff8081817b63b679017b76003ac82279 (used : Nat) :
    (∃ r : Int, left_ff8081817b63b679017b76003ac82279 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817b63b679017b76003ac82279 .workday 6, left_ff8081817b63b679017b76003ac82279 .workday 7, left_ff8081817b63b679017b76003ac82279 .workday 8, left_ff8081817b63b679017b76003ac82279 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文
第四十五条　公共汽电车驾驶人员、随车安全保卫等人员以及出租汽车驾驶人员违反本条例第二十四条规定，发现乘客携带国家规定的危险物品或者其他禁止携带的物品，未制止其乘车或者制止无效未及时向公安机关报告的，由公安机关处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081817e9b236f017efb597245684e := inBand 20000 50000
theorem rule_ff8081817e9b236f017efb597245684e (fen : Nat) :
    fine_ff8081817e9b236f017efb597245684e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817e9b236f017efb597245684e 19999, fine_ff8081817e9b236f017efb597245684e 20000, fine_ff8081817e9b236f017efb597245684e 50000, fine_ff8081817e9b236f017efb597245684e 50001) =
    (false, true, true, false) := by decide

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文
第二十一条　省内出版单位应当自图书报刊、音像制品等正式出版物出版之日起三十日内，向省级公共图书馆交存一册（套、件）正式出版物。省级公共图书馆可以根据正式出版物金额、体量等因素，与出版单位就交存时间、交存方式等进行协商，国家另有规定的除外。
鼓励省内出版单位向所在地其他公共图书馆交存正式出版物。
接收交存出版物的公共图书馆应当出具接收凭证，按照规定做好交存出版物的保存、管理和使用，并定期编制交存出版物目录，向社会公布。
期限余量 · 「自图书报刊、音像制品等正式出版物出版之日起三十日内」
-/
def left_ff80818199e72d6e019a5203554d1bb5 := remaining .day 30
theorem rule_ff80818199e72d6e019a5203554d1bb5 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a5203554d1bb5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a5203554d1bb5 .day 29, left_ff80818199e72d6e019a5203554d1bb5 .day 30, left_ff80818199e72d6e019a5203554d1bb5 .day 31, left_ff80818199e72d6e019a5203554d1bb5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文
第二十四条　公共场所经营者违反本条例第十条第一项和第四项、第十二条第一项和第二项、第十三条第一款规定的，由公安机关责令限期改正；逾期未改正的，给予警告，并可以视情节轻重处二百元以上二千元以下罚款。
公共场所经营者违反本条例第十五条、第十六条规定，未向公安机关备案或者书面告知公安机关的，由县级公安机关责令改正，给予警告。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818199e72aa4019a520ccf131ff8 := inBand 20000 200000
theorem rule_ff80818199e72aa4019a520ccf131ff8 (fen : Nat) :
    fine_ff80818199e72aa4019a520ccf131ff8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818199e72aa4019a520ccf131ff8 19999, fine_ff80818199e72aa4019a520ccf131ff8 20000, fine_ff80818199e72aa4019a520ccf131ff8 200000, fine_ff80818199e72aa4019a520ccf131ff8 200001) =
    (false, true, true, false) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文
第十九条　公证机构经审查，认为申请提供的证明材料真实、合法、充分，申请公证的事项真实、合法的，除因不可抗力、需要进一步补充证明材料或者核实有关情况的外，应当自受理申请之日起十五个工作日内向当事人出具公证书。
当事人确有困难不能亲自到公证机构办理公证的，公证机构根据情况可以指派公证员到其住所或者临时住处为其办理公证。
期限余量 · 「自受理申请之日起十五个工作日内」
-/
def left_4028abcc61277793016127c887f60967 := remaining .workday 15
theorem rule_4028abcc61277793016127c887f60967 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c887f60967 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127c887f60967 .workday 14, left_4028abcc61277793016127c887f60967 .workday 15, left_4028abcc61277793016127c887f60967 .workday 16, left_4028abcc61277793016127c887f60967 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文
第三十四条　从公路用地外缘起，国道不少于二十米、省道不少于十五米、县道不少于十米、乡道不少于五米的区域为公路建筑控制区范围。新建、改建、扩建公路的建筑控制区范围，应当自公路初步设计批准之日起三十日内，由公路沿线县级以上地方人民政府依照本条例划定并公告。
在公路建筑控制区范围内，除公路防护、养护需要和必要的农田水利设施建设外，禁止修建建筑物和构筑物；需要埋设管线、电缆等设施的，应当事先经交通运输主管部门批准。公路建筑控制区划定前已经合法修建的建筑物、构筑物不得扩建，因公路建设或者保障公路运行安全等原因需要拆除、迁移的，应当依法给予补偿。
期限余量 · 「自公路初步设计批准之日起三十日内」
-/
def left_ff808181971b83ab0197c3c8baca3b7c := remaining .day 30
theorem rule_ff808181971b83ab0197c3c8baca3b7c (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197c3c8baca3b7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b83ab0197c3c8baca3b7c .day 29, left_ff808181971b83ab0197c3c8baca3b7c .day 30, left_ff808181971b83ab0197c3c8baca3b7c .day 31, left_ff808181971b83ab0197c3c8baca3b7c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文
第八十条　违反本条例第二十五条第二款、第三十二条第三款规定，擅自改变养老服务设施用途、侵占住宅区养老服务配建用房和其他规划用于社区养老服务的设施的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181842c261c0184312e43670f0a := inBand 3000000 10000000
theorem rule_ff808181842c261c0184312e43670f0a (fen : Nat) :
    fine_ff808181842c261c0184312e43670f0a fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181842c261c0184312e43670f0a 2999999, fine_ff808181842c261c0184312e43670f0a 3000000, fine_ff808181842c261c0184312e43670f0a 10000000, fine_ff808181842c261c0184312e43670f0a 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文
第三十一条　违反本条例第十四条规定进行舱室驱气、熏舱，或者焚烧船舶垃圾的，由交通运输主管部门或者海事管理机构责令停止违法行为，可以处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54a6401a06bb997a41604 := inBand 20000 100000
theorem rule_ff8081819ff54a6401a06bb997a41604 (fen : Nat) :
    fine_ff8081819ff54a6401a06bb997a41604 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bb997a41604 19999, fine_ff8081819ff54a6401a06bb997a41604 20000, fine_ff8081819ff54a6401a06bb997a41604 100000, fine_ff8081819ff54a6401a06bb997a41604 100001) =
    (false, true, true, false) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文
第三十七条　违反本条例第十四条第三款规定，未按照规定保存维修记录的，由县级以上农业机械化主管部门责令改正，给予警告；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127c4c962059f := inBand 50000 200000
theorem rule_4028abcc61277793016127c4c962059f (fen : Nat) :
    fine_4028abcc61277793016127c4c962059f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127c4c962059f 49999, fine_4028abcc61277793016127c4c962059f 50000, fine_4028abcc61277793016127c4c962059f 200000, fine_4028abcc61277793016127c4c962059f 200001) =
    (false, true, true, false) := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文
第二十九条　农民专业合作社、涉农企业、家庭农场等项目申报主体骗取农业综合开发财政资金的，由农业综合开发主管部门逐级追回被骗取的财政资金，没收违法所得，并处被骗取财政资金百分之十以上百分之五十以下的罚款；对其直接负责的主管人员和其他直接责任人员处三千元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec0bb53ae0cc5 := inBand 300000 5000000
theorem rule_ff8080816eb1afb8016ec0bb53ae0cc5 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0bb53ae0cc5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0bb53ae0cc5 299999, fine_ff8080816eb1afb8016ec0bb53ae0cc5 300000, fine_ff8080816eb1afb8016ec0bb53ae0cc5 5000000, fine_ff8080816eb1afb8016ec0bb53ae0cc5 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文
第六十一条　违反本条例第二十九条第五项规定，在农产品生产中使用农药、兽药或者其他有毒有害物质捕捞、捕猎的，由农业农村主管部门没收违法所得，并对个人处一万元以下罚款，对单位处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819c46fcc5019c97ced31e29c5 := inBand 5000000 10000000
theorem rule_ff8081819c46fcc5019c97ced31e29c5 (fen : Nat) :
    fine_ff8081819c46fcc5019c97ced31e29c5 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c97ced31e29c5 4999999, fine_ff8081819c46fcc5019c97ced31e29c5 5000000, fine_ff8081819c46fcc5019c97ced31e29c5 10000000, fine_ff8081819c46fcc5019c97ced31e29c5 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文
第五十二条　违反本条例第二十八条第一款规定，车辆在村道上超限运输的，由县（市、区）交通运输主管部门责令改正，可以处二千元以上二万元以下罚款。
违反本条例第二十八条第二款规定，损坏、擅自移动农村公路限高、限宽设施的，由县（市、区）交通运输主管部门责令限期改正、恢复原状，可以处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8080816fbc57c101712a46a2ed3f60 := inBand 200000 2000000
theorem rule_ff8080816fbc57c101712a46a2ed3f60 (fen : Nat) :
    fine_ff8080816fbc57c101712a46a2ed3f60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8080816fbc57c101712a46a2ed3f60 199999, fine_ff8080816fbc57c101712a46a2ed3f60 200000, fine_ff8080816fbc57c101712a46a2ed3f60 2000000, fine_ff8080816fbc57c101712a46a2ed3f60 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文
第三十二条　提出仲裁要求的一方应当向仲裁委员会提出书面申请。仲裁裁决一般应当在收到仲裁申请之日起六十日内作出。
当事人对仲裁委员会作出的仲裁裁决不服的，可以在收到裁决书之日起三十日内向人民法院起诉。逾期不起诉的，裁决书即发生法律效力。
对发生法律效力的裁决书，当事人应当履行。一方当事人在法定期限内不起诉又不履行仲裁裁决的，另一方当事人可以申请人民法院执行。
期限余量 · 「三十日内」
-/
def left_ff808081752b7d430176d16f242e5782 := remaining .day 30
theorem rule_ff808081752b7d430176d16f242e5782 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176d16f242e5782 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430176d16f242e5782 .day 29, left_ff808081752b7d430176d16f242e5782 .day 30, left_ff808081752b7d430176d16f242e5782 .day 31, left_ff808081752b7d430176d16f242e5782 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文
第九条　低收入农户按照下列程序确定：
（一）村（居）民委员会在本村（居住地区）公布低收入农户申报公告；
（二）农户向村（居）民委员会提出申请；
（三）村（居）民委员会对提出申请的农户进行初审后，召开村（居）民会议或者村（居）民代表会议进行评议，并公示评议结果；
（四）乡镇人民政府、街道办事处对评议结果进行审核，并公示审核结果；
（五）县级人民政府对审核结果进行确认，由村（居）民委员会公示确认的名单。
村民对审核结果有异议的，可以自审核结果公示之日起三十日内向乡镇人民政府、街道办事处提出复核申请，乡镇人民政府、街道办事处应当进行调查、核实，并在十个工作日内公示复核结果。
期限余量 · 「自审核结果公示之日起三十日内」
-/
def left_4028abcc61277793016127c644350714 := remaining .day 30
theorem rule_4028abcc61277793016127c644350714 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c644350714 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c644350714 .day 29, left_4028abcc61277793016127c644350714 .day 30, left_4028abcc61277793016127c644350714 .day 31, left_4028abcc61277793016127c644350714 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文
第五十七条　违反本条例第二十三条第三款规定，未先行建设替代工程的，由县（市、区）人民政府水行政主管部门责令改正，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80808175265dd40176d0784e0c4754 := inBand 1000000 10000000
theorem rule_ff80808175265dd40176d0784e0c4754 (fen : Nat) :
    fine_ff80808175265dd40176d0784e0c4754 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808175265dd40176d0784e0c4754 999999, fine_ff80808175265dd40176d0784e0c4754 1000000, fine_ff80808175265dd40176d0784e0c4754 10000000, fine_ff80808175265dd40176d0784e0c4754 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文
第三十八条　农村集体经济组织实行财务公开制度，应当将财务、涉农补贴、涉农负担、土地征收征用补偿等信息上墙公布，并通过印发到户、召开会议、运用信息化手段等形式进行公开，接受成员监督。
农村集体经济组织应当年初公布财务收支计划，按月或者按季度公布各项收入、支出情况，年终公布经营管理、债权债务以及收益分配等情况。发生重大财务事项的，应当自重大财务事项发生之日起五日内向本集体经济组织成员公布。重大财务事项的标准由县级农村集体资产主管部门确定。
实行会计委托代理服务的，代理机构应当按照规定及时提供相应的财务公开资料，并协助农村集体经济组织进行财务公开。
农村集体经济组织成员对财务公开事项有异议的，可以自公布之日起十五日内，向监事会提出核实申请；监事会应当进行核实，自接到申请之日起三十日内将核实结果书面答复申请人并予以公布。
期限余量 · 「自公布之日起十五日内」
-/
def left_2c90e5bb6200722a01645f4357f27f33 := remaining .day 15
theorem rule_2c90e5bb6200722a01645f4357f27f33 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6200722a01645f4357f27f33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb6200722a01645f4357f27f33 .day 14, left_2c90e5bb6200722a01645f4357f27f33 .day 15, left_2c90e5bb6200722a01645f4357f27f33 .day 16, left_2c90e5bb6200722a01645f4357f27f33 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文
第七十条　省人民代表大会制定的地方性法规由大会主席团发布公告予以公布，常务委员会制定的地方性法规由常务委员会发布公告予以公布。设区的市人民代表大会及其常务委员会制定的地方性法规报经批准后，由设区的市人民代表大会常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的文本。地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
省人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《江苏省人民代表大会常务委员会公报》、江苏人大网上刊载，并自法规通过之日起十个工作日内将文本在《新华日报》上刊载。在《江苏省人民代表大会常务委员会公报》上刊载的文本为标准文本。
地方性法规公布后，法制工作委员会应当及时将文本纳入江苏省法规规章规范性文件数据库。
期限余量 · 「自法规通过之日起十个工作日内」
-/
def left_ff8081818d736e08018dc59da2e2017e := remaining .workday 10
theorem rule_ff8081818d736e08018dc59da2e2017e (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018dc59da2e2017e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736e08018dc59da2e2017e .workday 9, left_ff8081818d736e08018dc59da2e2017e .workday 10, left_ff8081818d736e08018dc59da2e2017e .workday 11, left_ff8081818d736e08018dc59da2e2017e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文
第四十五条　违反本条例第三十四条第二款规定，在乡村从事动物诊疗活动的乡村兽医未备案的，由县级人民政府农业农村主管部门责令改正，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181927f127601967b78215b182c := inBand 50000 100000
theorem rule_ff808181927f127601967b78215b182c (fen : Nat) :
    fine_ff808181927f127601967b78215b182c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181927f127601967b78215b182c 49999, fine_ff808181927f127601967b78215b182c 50000, fine_ff808181927f127601967b78215b182c 100000, fine_ff808181927f127601967b78215b182c 100001) =
    (false, true, true, false) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文
第十二条　劳动合同由用人单位与劳动者协商一致，并经用人单位与劳动者在劳动合同文本上签字或者盖章生效。
劳动合同同时使用中文和外文文本的，合同内容应当一致，不一致的以中文文本为准。
劳动合同文本由用人单位和劳动者各执一份。用人单位应当自劳动合同订立之日起五个工作日内将文本交付劳动者本人，不得扣押。
期限余量 · 「自劳动合同订立之日起五个工作日内」
-/
def left_4028abcc612777930161283c39577ba8 := remaining .workday 5
theorem rule_4028abcc612777930161283c39577ba8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283c39577ba8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161283c39577ba8 .workday 4, left_4028abcc612777930161283c39577ba8 .workday 5, left_4028abcc612777930161283c39577ba8 .workday 6, left_4028abcc612777930161283c39577ba8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文
第十二条　参加基本医疗保险应当向当地医疗保障经办机构申请办理参保登记。
高等院校、职业院校（含技工院校）学生由学校统一办理参保登记，个人缴费部分由学校代收代缴。被认定为资助参保救助对象、残疾人的学生，可以选择参加认定地基本医疗保险。
用人单位应当自成立之日起三十日内申请办理参保登记。
期限余量 · 「自成立之日起三十日内」
-/
def left_ff80818186548a9001865834f2916ab1 := remaining .day 30
theorem rule_ff80818186548a9001865834f2916ab1 (used : Nat) :
    (∃ r : Int, left_ff80818186548a9001865834f2916ab1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818186548a9001865834f2916ab1 .day 29, left_ff80818186548a9001865834f2916ab1 .day 30, left_ff80818186548a9001865834f2916ab1 .day 31, left_ff80818186548a9001865834f2916ab1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文
第二十四条　侵占、挪用、贪污捐赠款物的，由县级以上地方人民政府有关部门责令退还所用、所得款物，并处以三千元以上三万元以下罚款；对直接责任人员，依照有关规定予以处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127d0f82d10a4 := inBand 300000 3000000
theorem rule_4028abcc61277793016127d0f82d10a4 (fen : Nat) :
    fine_4028abcc61277793016127d0f82d10a4 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127d0f82d10a4 299999, fine_4028abcc61277793016127d0f82d10a4 300000, fine_4028abcc61277793016127d0f82d10a4 3000000, fine_4028abcc61277793016127d0f82d10a4 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文
第四十条　违反本条例第二十四条第二款规定，未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门责令停止建设，并依法给予处罚。
违反本条例第二十四条第三款规定，在施工中发现地上、地下文物时仍进行施工，不保护现场的，由文物行政主管部门予以制止，责令停止破坏行为，限期采取补救措施，并可处以五千元以上五万元以下的罚款。造成文物损坏的，依照国家有关法律、法规的规定予以处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161283890247808 := inBand 500000 5000000
theorem rule_4028abcc612777930161283890247808 (fen : Nat) :
    fine_4028abcc612777930161283890247808 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161283890247808 499999, fine_4028abcc612777930161283890247808 500000, fine_4028abcc612777930161283890247808 5000000, fine_4028abcc612777930161283890247808 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文
第二十条　发展规划以及专项规划、区域规划应当自批准或者决定之日起二十个工作日内向社会公布，法律、法规另有规定或者涉及国家秘密的除外。
发展规划应当自公布之日起二十个工作日内，由发展改革部门报送上一级发展改革部门；专项规划、区域规划应当自公布之日起二十个工作日内，由规划编制或者拟订部门报送同级发展改革部门。
期限余量 · 「自批准或者决定之日起二十个工作日内」
-/
def left_ff8081819150458d01919d50d12e3bfd := remaining .workday 20
theorem rule_ff8081819150458d01919d50d12e3bfd (used : Nat) :
    (∃ r : Int, left_ff8081819150458d01919d50d12e3bfd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819150458d01919d50d12e3bfd .workday 19, left_ff8081819150458d01919d50d12e3bfd .workday 20, left_ff8081819150458d01919d50d12e3bfd .workday 21, left_ff8081819150458d01919d50d12e3bfd .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文
第四十四条　对在申请认定过程中存在严重弄虚作假行为的高新技术企业，由认定机构取消其高新技术企业资格，由税务机关依法追缴其已享受的高新技术企业税收优惠，由科技行政部门视情节轻重对该企业处以二千元以上三万元以下的罚款。
罚款区间 · 「二千元以上三万元以下的罚款」
-/
def fine_ff8081817cbae2b2017cc99cefc148c3 := inBand 200000 3000000
theorem rule_ff8081817cbae2b2017cc99cefc148c3 (fen : Nat) :
    fine_ff8081817cbae2b2017cc99cefc148c3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (fine_ff8081817cbae2b2017cc99cefc148c3 199999, fine_ff8081817cbae2b2017cc99cefc148c3 200000, fine_ff8081817cbae2b2017cc99cefc148c3 3000000, fine_ff8081817cbae2b2017cc99cefc148c3 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文
第四十五条　个人、法人或者其他组织未经登记、超出登记业务范围，或者《司法鉴定许可证》、《司法鉴定人执业证》有效期届满仍从事本条例第三条规定司法鉴定业务的，由省司法行政部门责令停止司法鉴定活动，给予警告、没收违法所得，并可以处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127e76b192696 := inBand 500000 3000000
theorem rule_4028abcc61277793016127e76b192696 (fen : Nat) :
    fine_4028abcc61277793016127e76b192696 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127e76b192696 499999, fine_4028abcc61277793016127e76b192696 500000, fine_4028abcc61277793016127e76b192696 3000000, fine_4028abcc61277793016127e76b192696 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文
第十八条　建议审查的规范性文件不属于本级人民代表大会常务委员会审查范围的，备案审查工作机构应当自收到审查建议之日起十个工作日内告知审查建议提出人向有权审查机关的备案审查工作机构提出，或者按照本条例第二十四条第一款的规定处理，并通知审查建议提出人。
期限余量 · 「自收到审查建议之日起十个工作日内」
-/
def left_ff808181927f12760194168c3da86639 := remaining .workday 10
theorem rule_ff808181927f12760194168c3da86639 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760194168c3da86639 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f12760194168c3da86639 .workday 9, left_ff808181927f12760194168c3da86639 .workday 10, left_ff808181927f12760194168c3da86639 .workday 11, left_ff808181927f12760194168c3da86639 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文
第四十九条　在县级行政区域内的各选区的投票选举，时间可以错开进行，一般从统一确定的选举日起的五日内完成。如果因特殊情况需要适当提前或者推迟选举的，须经选举委员会批准。
期限余量 · 「五日内」
-/
def left_ff8081819e48b493019eee4bf9a65c31 := remaining .day 5
theorem rule_ff8081819e48b493019eee4bf9a65c31 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019eee4bf9a65c31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819e48b493019eee4bf9a65c31 .day 4, left_ff8081819e48b493019eee4bf9a65c31 .day 5, left_ff8081819e48b493019eee4bf9a65c31 .day 6, left_ff8081819e48b493019eee4bf9a65c31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文
第八十三条　违反本条例第六十三条第一款规定，未按照规定收集、贮存、运输、利用、处置实验室固体废物的，由生态环境主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a06bb553dc47f7 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a06bb553dc47f7 (fen : Nat) :
    fine_ff8081819ff541ea01a06bb553dc47f7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06bb553dc47f7 199999, fine_ff8081819ff541ea01a06bb553dc47f7 200000, fine_ff8081819ff541ea01a06bb553dc47f7 2000000, fine_ff8081819ff541ea01a06bb553dc47f7 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文
第四十六条　被征地农民的社会保障费用主要用于符合条件的被征地农民的养老保险等社会保险缴费补贴，单独列支，专款专用。设区的市、县（市、区）人力资源社会保障部门应当在征收土地公告发布之日起十个工作日内将被征地农民社会保障资金记入其在保障资金专户中的个人分账户。被征地农民社会保障费用的筹集、管理和使用办法由省人民政府制定。
期限余量 · 「十个工作日内」
-/
def left_ff808081777d07c501777f713ffd02b6 := remaining .workday 10
theorem rule_ff808081777d07c501777f713ffd02b6 (used : Nat) :
    (∃ r : Int, left_ff808081777d07c501777f713ffd02b6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081777d07c501777f713ffd02b6 .workday 9, left_ff808081777d07c501777f713ffd02b6 .workday 10, left_ff808081777d07c501777f713ffd02b6 .workday 11, left_ff808081777d07c501777f713ffd02b6 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文
第七十五条　违反本条例第二十七条规定，使用不符合土壤污染防治要求的塑料防尘网或者未按规定回收塑料防尘网，造成在工地土壤中残留的，由住房城乡建设、交通运输、水利等主管部门按照职责分工责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06bb4549015e3 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a06bb4549015e3 (fen : Nat) :
    fine_ff8081819ff54a6401a06bb4549015e3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bb4549015e3 4999999, fine_ff8081819ff54a6401a06bb4549015e3 5000000, fine_ff8081819ff54a6401a06bb4549015e3 10000000, fine_ff8081819ff54a6401a06bb4549015e3 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文
第二十三条　矿产资源开采、地下工程建设疏干排水量达到省人民政府规定的规模的，应当依法申请取水许可，安装排水计量设施，布设地下水位监测设施，定期向取水许可审批机关报送疏干排水量和地下水水位状况，并建立健全台账。
为保障矿井等地下工程施工安全和生产安全必须进行临时应急取（排）水的，不需要申请取水许可。取（排）水单位和个人应当于临时应急取（排）水结束后五个工作日内，向有管理权限的水行政主管部门备案。
期限余量 · 「五个工作日内」
-/
def left_ff808181927f09310194168303c658e2 := remaining .workday 5
theorem rule_ff808181927f09310194168303c658e2 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310194168303c658e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f09310194168303c658e2 .workday 4, left_ff808181927f09310194168303c658e2 .workday 5, left_ff808181927f09310194168303c658e2 .workday 6, left_ff808181927f09310194168303c658e2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文
第二十三条　建设项目的地名标志应当在竣工验收前设置完成，其他地名标志应当自地名批准之日起六十日内设置完成。
期限余量 · 「自地名批准之日起六十日内」
-/
def left_ff80818199e72d6e019a51fb7de21b58 := remaining .day 60
theorem rule_ff80818199e72d6e019a51fb7de21b58 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a51fb7de21b58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818199e72d6e019a51fb7de21b58 .day 59, left_ff80818199e72d6e019a51fb7de21b58 .day 60, left_ff80818199e72d6e019a51fb7de21b58 .day 61, left_ff80818199e72d6e019a51fb7de21b58 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文
第六十一条　依照本条例规定对地方金融组织处以行政处罚的，可以同时对负有直接责任的董事、监事、高级管理人员处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817ca25a70017ca5f7c1a90acd := inBand 1000000 5000000
theorem rule_ff8081817ca25a70017ca5f7c1a90acd (fen : Nat) :
    fine_ff8081817ca25a70017ca5f7c1a90acd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817ca25a70017ca5f7c1a90acd 999999, fine_ff8081817ca25a70017ca5f7c1a90acd 1000000, fine_ff8081817ca25a70017ca5f7c1a90acd 5000000, fine_ff8081817ca25a70017ca5f7c1a90acd 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文
第四十一条　违反本条例第十二条第一款规定，未按期如实报送监测资料的，由县级以上地方人民政府自然资源主管部门责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808174a08a160174bf2d022f105e := inBand 100000 500000
theorem rule_ff80808174a08a160174bf2d022f105e (fen : Nat) :
    fine_ff80808174a08a160174bf2d022f105e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808174a08a160174bf2d022f105e 99999, fine_ff80808174a08a160174bf2d022f105e 100000, fine_ff80808174a08a160174bf2d022f105e 500000, fine_ff80808174a08a160174bf2d022f105e 500001) =
    (false, true, true, false) := by decide

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文
第五十条　违反本条例规定，有下列行为之一的，由城乡供水主管部门责令改正，有违法所得的没收违法所得，并处以三千元以上三万元以下罚款；造成损失的，赔偿损失；构成犯罪的，依法追究刑事责任：
（一）擅自挖掘、占压供水管道及其附属设施；
（二）用户擅自转供城乡公共供水或者将居民生活饮用水改作其他用水。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a06bb8c5393907 := inBand 300000 3000000
theorem rule_ff8081819ff54ab801a06bb8c5393907 (fen : Nat) :
    fine_ff8081819ff54ab801a06bb8c5393907 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bb8c5393907 299999, fine_ff8081819ff54ab801a06bb8c5393907 300000, fine_ff8081819ff54ab801a06bb8c5393907 3000000, fine_ff8081819ff54ab801a06bb8c5393907 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文
第四十三条　 乡村建设规划许可证的办理，城乡规划主管部门应当自受理之日起二十个工作日内作出许可决定。
建设用地规划许可证、建设工程规划许可证的办理，城乡规划主管部门应当自受理之日起三十个工作日内作出许可决定。在三十个工作日内不能作出决定的，经城乡规划主管部门负责人批准，可以延长十个工作日，并应当将延长期限的理由告知申请人。
期限余量 · 「自受理之日起三十个工作日内」
-/
def left_ff8080816eb1afb8016eba6f154f668d := remaining .workday 30
theorem rule_ff8080816eb1afb8016eba6f154f668d (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eba6f154f668d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8080816eb1afb8016eba6f154f668d .workday 29, left_ff8080816eb1afb8016eba6f154f668d .workday 30, left_ff8080816eb1afb8016eba6f154f668d .workday 31, left_ff8080816eb1afb8016eba6f154f668d .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文
第六十二条　违反本条例第九条规定，市容环卫责任人不履行市容环卫责任，未保持责任区内地面干净、立面整洁、设施完好的，由设区的市、县（市、区）城市管理主管部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a06bb784813906 := inBand 20000 200000
theorem rule_ff8081819ff54ab801a06bb784813906 (fen : Nat) :
    fine_ff8081819ff54ab801a06bb784813906 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bb784813906 19999, fine_ff8081819ff54ab801a06bb784813906 20000, fine_ff8081819ff54ab801a06bb784813906 200000, fine_ff8081819ff54ab801a06bb784813906 200001) =
    (false, true, true, false) := by decide

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文
第三十五条　设立房地产价格评估机构，应当向市场监督管理部门申请办理登记。房地产价格评估机构应当自领取营业执照之日起三十日内向房产管理部门备案，房产管理部门应当及时将房地产价格评估机构报备的其机构名称、评估人员等情况向社会公告。
房地产价格评估人员应当取得执业资格，并依法办理注册手续。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff808081752b7d430176d13b783256f0 := remaining .day 30
theorem rule_ff808081752b7d430176d13b783256f0 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176d13b783256f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d430176d13b783256f0 .day 29, left_ff808081752b7d430176d13b783256f0 .day 30, left_ff808081752b7d430176d13b783256f0 .day 31, left_ff808081752b7d430176d13b783256f0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文
第二十四条　擅自占用城市绿化用地的，由城市人民政府建设（园林）行政主管部门责令限期退还、恢复原状，可以并处所占绿化用地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff808181971b89730197c3cd42890ace := inBand 50000 100000
theorem rule_ff808181971b89730197c3cd42890ace (fen : Nat) :
    fine_ff808181971b89730197c3cd42890ace fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181971b89730197c3cd42890ace 49999, fine_ff808181971b89730197c3cd42890ace 50000, fine_ff808181971b89730197c3cd42890ace 100000, fine_ff808181971b89730197c3cd42890ace 100001) =
    (false, true, true, false) := by decide

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文
第五十六条　违反本条例第十条第二款规定，基层医疗卫生机构拒绝提供或者扣减免费服务项目的，由县（市、区）卫生健康部门责令改正，给予警告，可以视情节轻重并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818188c8adb8018928ed0c49496a := inBand 1000000 10000000
theorem rule_ff80818188c8adb8018928ed0c49496a (fen : Nat) :
    fine_ff80818188c8adb8018928ed0c49496a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818188c8adb8018928ed0c49496a 999999, fine_ff80818188c8adb8018928ed0c49496a 1000000, fine_ff80818188c8adb8018928ed0c49496a 10000000, fine_ff80818188c8adb8018928ed0c49496a 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文
第三十四条　故意损坏基本农田保护标志的，责令恢复原状，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612839ffa37969 := inBand 20000 100000
theorem rule_4028abcc6127779301612839ffa37969 (fen : Nat) :
    fine_4028abcc6127779301612839ffa37969 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc6127779301612839ffa37969 19999, fine_4028abcc6127779301612839ffa37969 20000, fine_4028abcc6127779301612839ffa37969 100000, fine_4028abcc6127779301612839ffa37969 100001) =
    (false, true, true, false) := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文
第七十九条　违反本条例第三十七条第二款规定，未建立泄漏检测与修复制度的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06bb2cad515db := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a06bb2cad515db (fen : Nat) :
    fine_ff8081819ff54a6401a06bb2cad515db fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bb2cad515db 999999, fine_ff8081819ff54a6401a06bb2cad515db 1000000, fine_ff8081819ff54a6401a06bb2cad515db 10000000, fine_ff8081819ff54a6401a06bb2cad515db 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文
第六十二条　违反本条例第四十三条第二项规定，单位销售、使用含磷洗涤用品的，由市场监督管理部门责令停止违法行为，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817cbae136017ccb03cd3b4dae := inBand 200000 1000000
theorem rule_ff8081817cbae136017ccb03cd3b4dae (fen : Nat) :
    fine_ff8081817cbae136017ccb03cd3b4dae fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817cbae136017ccb03cd3b4dae 199999, fine_ff8081817cbae136017ccb03cd3b4dae 200000, fine_ff8081817cbae136017ccb03cd3b4dae 1000000, fine_ff8081817cbae136017ccb03cd3b4dae 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文
第三十四条　违反本条例规定，个人在太湖风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌活动的，由市、县管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127c5f7d306c6 := inBand 100000 1000000
theorem rule_4028abcc61277793016127c5f7d306c6 (fen : Nat) :
    fine_4028abcc61277793016127c5f7d306c6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c5f7d306c6 99999, fine_4028abcc61277793016127c5f7d306c6 100000, fine_4028abcc61277793016127c5f7d306c6 1000000, fine_4028abcc61277793016127c5f7d306c6 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文
第十三条　申报、举荐见义勇为人员应当提供有关证明材料和线索。
公安机关应当自收到申报、举荐之日起十五日内作出确认或者不予确认见义勇为人员的决定，并告知申报人、举荐人；情况复杂的，可以延长至六十日。公安机关经调查核实，对事实清楚、符合见义勇为人员条件的，应当予以确认。
公安机关对见义勇为调查核实时，见义勇为受益人、知情人和有关单位应当配合，如实提供有关证明材料，不得隐瞒、歪曲事实。
期限余量 · 「自收到申报、举荐之日起十五日内」
-/
def left_2c90e5bb65c68cfd0167df32362d40a9 := remaining .day 15
theorem rule_2c90e5bb65c68cfd0167df32362d40a9 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167df32362d40a9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb65c68cfd0167df32362d40a9 .day 14, left_2c90e5bb65c68cfd0167df32362d40a9 .day 15, left_2c90e5bb65c68cfd0167df32362d40a9 .day 16, left_2c90e5bb65c68cfd0167df32362d40a9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文
第六十八条　生产经营单位的主要负责人未履行本条例第十五条第一项至第五项规定的安全生产职责的，责令限期改正，处一万元以上五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，并责令生产经营单位停产停业整顿。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818187aa33300187bb03311b48a8 := inBand 1000000 5000000
theorem rule_ff80818187aa33300187bb03311b48a8 (fen : Nat) :
    fine_ff80818187aa33300187bb03311b48a8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818187aa33300187bb03311b48a8 999999, fine_ff80818187aa33300187bb03311b48a8 1000000, fine_ff80818187aa33300187bb03311b48a8 5000000, fine_ff80818187aa33300187bb03311b48a8 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文
第十二条　设立宗教院校，由省宗教团体向省宗教事务部门提出申请。省宗教事务部门应当自收到申请之日起三十日内，提出审核意见，报国家宗教事务部门审批。
宗教院校变更校址、校名、隶属关系、培养目标、学制、办学规模等以及合并、分设和终止，应当按照前款规定的程序办理。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8080816fbc57c101705b2e196f6796 := remaining .day 30
theorem rule_ff8080816fbc57c101705b2e196f6796 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101705b2e196f6796 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c101705b2e196f6796 .day 29, left_ff8080816fbc57c101705b2e196f6796 .day 30, left_ff8080816fbc57c101705b2e196f6796 .day 31, left_ff8080816fbc57c101705b2e196f6796 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文
第十三条　人民防空工程建设项目应当按照国家和省有关规定，实行招标投标制度。承担人民防空工程任务的单位，应当具有与该工程项目相适应的工程设计、施工和监理资质，并严格执行国家规定的人民防空工程防护标准、质量标准、技术规范等。
人民防空工程设计审查按照国家和省有关施工图设计文件审查规定执行。人防主管部门应当加强对人民防空工程防护安全性的监督检查。
人防主管部门负责人民防空工程建设质量的监督管理，可以委托人民防空工程质量监督站或者有关建设工程质量监督机构实施监督。接受委托的工程质量监督机构应当按照国家有关法律、法规，强制性标准及设计文件，对工程质量进行监督，对建设单位申报竣工的工程，出具人民防空工程质量监督报告。
人民防空工程建设单位应当自工程竣工验收合格之日起十五日内，将工程竣工验收报告和接受委托的工程质量监督机构及有关部门出具的认可文件报人防主管部门备案。
期限余量 · 「自工程竣工验收合格之日起十五日内」
-/
def left_ff808181971b83ab0197c3ca799d3ba4 := remaining .day 15
theorem rule_ff808181971b83ab0197c3ca799d3ba4 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197c3ca799d3ba4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b83ab0197c3ca799d3ba4 .day 14, left_ff808181971b83ab0197c3ca799d3ba4 .day 15, left_ff808181971b83ab0197c3ca799d3ba4 .day 16, left_ff808181971b83ab0197c3ca799d3ba4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文
第三十九条　凡违反本实施办法第十四条、第十五条、第十六条、第十九条规定的，由县级以上政府卫生行政部门责令限期改正，并可处五百元以上二万元以下罚款。对主管人员和直接责任人员由其所在单位或者上级机关给予行政处分。
有造成传染病流行危险的，由政府卫生行政部门报请同级人民政府采取强制措施。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_4028abcc6127779301612835fe0475e3 := inBand 50000 2000000
theorem rule_4028abcc6127779301612835fe0475e3 (fen : Nat) :
    fine_4028abcc6127779301612835fe0475e3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612835fe0475e3 49999, fine_4028abcc6127779301612835fe0475e3 50000, fine_4028abcc6127779301612835fe0475e3 2000000, fine_4028abcc6127779301612835fe0475e3 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文
第二十六条　违反本办法第十二条规定的，监督检查部门应当责令停止违法行为，可以根据情节处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016128432296029b := inBand 1000000 10000000
theorem rule_4028abcc61277793016128432296029b (fen : Nat) :
    fine_4028abcc61277793016128432296029b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128432296029b 999999, fine_4028abcc61277793016128432296029b 1000000, fine_4028abcc61277793016128432296029b 10000000, fine_4028abcc61277793016128432296029b 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文
第二十条　工会应当督促并协助用人单位对事故隐患和职业危害进行监控。
用人单位发生生产安全事故、职业病危害事故和其他严重影响职工安全与健康问题，应当及时报告有关部门和通报工会。事故的调查处理必须有工会参加。工会应当向有关部门提出处理意见和建议，有权要求依法追究直接负责的主管人员和有关责任人员的责任。有关部门应当在接到工会的意见和建议之日起十五日内，给予书面答复。
期限余量 · 「十五日内」
-/
def left_ff808181971b89730197c3c9d09c0a94 := remaining .day 15
theorem rule_ff808181971b89730197c3c9d09c0a94 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197c3c9d09c0a94 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b89730197c3c9d09c0a94 .day 14, left_ff808181971b89730197c3c9d09c0a94 .day 15, left_ff808181971b89730197c3c9d09c0a94 .day 16, left_ff808181971b89730197c3c9d09c0a94 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文
第二十条　村民小组设组长一名，由新一届村民委员会在选举结束后三十日内，召集村民小组会议推选产生。村民小组组长的任期与村民委员会任期相同，可以连选连任。
村民委员会成员可以兼任村民小组组长。
期限余量 · 「三十日内」
-/
def left_ff8081819e48b44c019eee47ffbc01ac := remaining .day 30
theorem rule_ff8081819e48b44c019eee47ffbc01ac (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019eee47ffbc01ac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b44c019eee47ffbc01ac .day 29, left_ff8081819e48b44c019eee47ffbc01ac .day 30, left_ff8081819e48b44c019eee47ffbc01ac .day 31, left_ff8081819e48b44c019eee47ffbc01ac .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文
第十二条　单位之间发生的林木、林地所有权和使用权的争议，由县级以上地方人民政府处理。
个人之间、个人与单位之间发生的林木所有权和林地使用权的争议，由当地乡镇人民政府或者县级人民政府处理。
当事人对人民政府的处理决定不服的，可以自接到处理决定通知之日起三十日内，向人民法院起诉。
在林木、林地权属争议解决以前，除因森林防火、林业有害生物防治、国家重大基础设施建设等需要外，当事人任何一方不得砍伐有争议的林木或者改变林地现状。
期限余量 · 「自接到处理决定通知之日起三十日内」
-/
def left_ff8081819ff541ea01a06bbf264a4832 := remaining .day 30
theorem rule_ff8081819ff541ea01a06bbf264a4832 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a06bbf264a4832 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff541ea01a06bbf264a4832 .day 29, left_ff8081819ff541ea01a06bbf264a4832 .day 30, left_ff8081819ff541ea01a06bbf264a4832 .day 31, left_ff8081819ff541ea01a06bbf264a4832 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文
第四十一条　违反本办法第十七条规定，进行非医学需要的胎儿性别鉴定的，由卫生健康行政部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上三万元以下罚款；情节严重的，吊销执业证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818180929401818f73ab237679 := inBand 1000000 3000000
theorem rule_ff8081818180929401818f73ab237679 (fen : Nat) :
    fine_ff8081818180929401818f73ab237679 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818180929401818f73ab237679 999999, fine_ff8081818180929401818f73ab237679 1000000, fine_ff8081818180929401818f73ab237679 3000000, fine_ff8081818180929401818f73ab237679 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文
第八十八条　企业未按照规定提取职工教育经费，或者侵占、挪用职工教育经费的，由人力资源社会保障部门责令限期改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e9b236f017f005b55a117e9 := inBand 1000000 5000000
theorem rule_ff8081817e9b236f017f005b55a117e9 (fen : Nat) :
    fine_ff8081817e9b236f017f005b55a117e9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e9b236f017f005b55a117e9 999999, fine_ff8081817e9b236f017f005b55a117e9 1000000, fine_ff8081817e9b236f017f005b55a117e9 5000000, fine_ff8081817e9b236f017f005b55a117e9 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文
第二十八条　违反本条例规定，用人单位有下列情形之一的，由人力资源社会保障部门责令限期改正；逾期不改正的，对其处以二千元以上二万元以下罚款：
（一）拒绝或者阻挠工会劳动法律监督的；
（二）拒绝向工会及其劳动法律监督组织提供相关资料的；
（三）提供虚假资料或者隐匿、毁灭资料的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80808174a08a160174bf4111d71108 := inBand 200000 2000000
theorem rule_ff80808174a08a160174bf4111d71108 (fen : Nat) :
    fine_ff80808174a08a160174bf4111d71108 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808174a08a160174bf4111d71108 199999, fine_ff80808174a08a160174bf4111d71108 200000, fine_ff80808174a08a160174bf4111d71108 2000000, fine_ff80808174a08a160174bf4111d71108 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文
第三十六条　用人单位未按时足额支付劳动者工资的，应当自拖欠发生之日起五日内向县级人力资源社会保障行政部门书面报告，并提出处理方案。
期限余量 · 「自拖欠发生之日起五日内」
-/
def left_ff8081819e48b44c019eee46da3b019a := remaining .day 5
theorem rule_ff8081819e48b44c019eee46da3b019a (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019eee46da3b019a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819e48b44c019eee46da3b019a .day 4, left_ff8081819e48b44c019eee46da3b019a .day 5, left_ff8081819e48b44c019eee46da3b019a .day 6, left_ff8081819e48b44c019eee46da3b019a .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文
第五十六条　违反本条例第二十四条第二款规定，以欺骗方式诱使用户点击广告内容的，由市场监督管理部门责令改正，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_2c90e5bb688822730168abe434380a63 := inBand 1000000 3000000
theorem rule_2c90e5bb688822730168abe434380a63 (fen : Nat) :
    fine_2c90e5bb688822730168abe434380a63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb688822730168abe434380a63 999999, fine_2c90e5bb688822730168abe434380a63 1000000, fine_2c90e5bb688822730168abe434380a63 3000000, fine_2c90e5bb688822730168abe434380a63 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文
第四十三条　违反本条例第十条第二款规定，出租、转让、承包广播电视站的，由广播电视行政部门责令改正，给予警告，没收违法所得，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_2c90e5b9617a3e490161c5a59f3305d7 := inBand 500000 2000000
theorem rule_2c90e5b9617a3e490161c5a59f3305d7 (fen : Nat) :
    fine_2c90e5b9617a3e490161c5a59f3305d7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5b9617a3e490161c5a59f3305d7 499999, fine_2c90e5b9617a3e490161c5a59f3305d7 500000, fine_2c90e5b9617a3e490161c5a59f3305d7 2000000, fine_2c90e5b9617a3e490161c5a59f3305d7 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文
第四十八条　承包人有本条例第二十一条第（四）项规定行为的，由建设行政主管部门责令改正，没收违法所得，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161283556577552 := inBand 5000000 10000000
theorem rule_4028abcc612777930161283556577552 (fen : Nat) :
    fine_4028abcc612777930161283556577552 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161283556577552 4999999, fine_4028abcc612777930161283556577552 5000000, fine_4028abcc612777930161283556577552 10000000, fine_4028abcc612777930161283556577552 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文
第二十八条　有服兵役义务的公民拒绝、逃避兵役登记的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其参加兵役登记，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819b697249019b71e80f844306 := inBand 200000 1000000
theorem rule_ff8081819b697249019b71e80f844306 (fen : Nat) :
    fine_ff8081819b697249019b71e80f844306 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819b697249019b71e80f844306 199999, fine_ff8081819b697249019b71e80f844306 200000, fine_ff8081819b697249019b71e80f844306 1000000, fine_ff8081819b697249019b71e80f844306 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文
第六十条　违反本条例第三十六条第二款规定，餐厨废弃物产生、收集单位和其他生产经营者未将餐厨废弃物交由具备相应资质条件的单位进行处置的，由县级以上地方人民政府市容环境卫生部门责令限期改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081817cbae2b2017cc9c9c8cf4b99 := inBand 10000000 100000000
theorem rule_ff8081817cbae2b2017cc9c9c8cf4b99 (fen : Nat) :
    fine_ff8081817cbae2b2017cc9c9c8cf4b99 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081817cbae2b2017cc9c9c8cf4b99 9999999, fine_ff8081817cbae2b2017cc9c9c8cf4b99 10000000, fine_ff8081817cbae2b2017cc9c9c8cf4b99 100000000, fine_ff8081817cbae2b2017cc9c9c8cf4b99 100000001) =
    (false, true, true, false) := by decide

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文
第十五条　采取查封、扣押措施，应当经县级以上行政执法部门负责人批准。经查实不属于假冒伪劣商品的，应当自作出鉴定结论之日起三日内解除查封、扣押措施；造成损失的，应当依法予以赔偿。
期限余量 · 「自作出鉴定结论之日起三日内」
-/
def left_ff8081817cbae136017ccadd0e934bf1 := remaining .day 3
theorem rule_ff8081817cbae136017ccadd0e934bf1 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccadd0e934bf1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817cbae136017ccadd0e934bf1 .day 2, left_ff8081817cbae136017ccadd0e934bf1 .day 3, left_ff8081817cbae136017ccadd0e934bf1 .day 4, left_ff8081817cbae136017ccadd0e934bf1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文
第五十八条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，按照规定向有关行政监督部门提交附有评标报告、中标结果的书面报告。
期限余量 · 「自确定中标人之日起十五日内」
-/
def left_ff808181864a5d91018653f9f1044f99 := remaining .day 15
theorem rule_ff808181864a5d91018653f9f1044f99 (used : Nat) :
    (∃ r : Int, left_ff808181864a5d91018653f9f1044f99 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181864a5d91018653f9f1044f99 .day 14, left_ff808181864a5d91018653f9f1044f99 .day 15, left_ff808181864a5d91018653f9f1044f99 .day 16, left_ff808181864a5d91018653f9f1044f99 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文
第四十九条　违反本条例第九条规定，未经批准设置、变更收费站，或者未按照批准的方案设置、变更收费站的，由省交通运输主管部门责令改正，并根据情节轻重处以五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff808181971b89730197c3c9382e0a8e := inBand 5000000 20000000
theorem rule_ff808181971b89730197c3c9382e0a8e (fen : Nat) :
    fine_ff808181971b89730197c3c9382e0a8e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181971b89730197c3c9382e0a8e 4999999, fine_ff808181971b89730197c3c9382e0a8e 5000000, fine_ff808181971b89730197c3c9382e0a8e 20000000, fine_ff808181971b89730197c3c9382e0a8e 20000001) =
    (false, true, true, false) := by decide

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文
第二十三条　综合督导和专项督导按照下列要求实施：
（一）确定督导事项，成立由三名以上督学组成的督导组；
（二）向被督导单位发出书面督导通知；
（三）被督导单位在规定时间内提交自评报告和相关材料；
（四）督导组审核被督导单位的自评报告和相关材料，确定督导重点；
（五）督导组通过听取汇报、教育活动观察、随堂听课等方式实施现场考察；
（六）督导组采取座谈会、随机访谈、问卷调查等形式听取学生及其家长、教师和社会公众的意见；
（七）督导组进行评议，形成初步督导意见，向被督导单位反馈，被督导单位可以进行申辩；
（八）教育督导机构根据初步督导意见，综合分析申辩意见，自督导结束之日起三十日内向被督导单位发出督导意见书；
（九）被督导单位对督导意见书有异议的，可以自收到督导意见书之日起十五日内向上一级教育督导机构申请复核，上一级教育督导机构应当自收到复核申请之日起三十日内作出复核意见。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_ff8081817e9b236f017efb6276b56e17 := remaining .day 30
theorem rule_ff8081817e9b236f017efb6276b56e17 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017efb6276b56e17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e9b236f017efb6276b56e17 .day 29, left_ff8081817e9b236f017efb6276b56e17 .day 30, left_ff8081817e9b236f017efb6276b56e17 .day 31, left_ff8081817e9b236f017efb6276b56e17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文
第四十条　违反本条例第十七条第二款规定，擅自变更已批准的修缮计划和工程设计方案中的重要内容进行施工的，由文物行政部门责令改正，造成严重后果的，处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff80818199e72d6e019a520b7f9e1c09 := inBand 5000000 50000000
theorem rule_ff80818199e72d6e019a520b7f9e1c09 (fen : Nat) :
    fine_ff80818199e72d6e019a520b7f9e1c09 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818199e72d6e019a520b7f9e1c09 4999999, fine_ff80818199e72d6e019a520b7f9e1c09 5000000, fine_ff80818199e72d6e019a520b7f9e1c09 50000000, fine_ff80818199e72d6e019a520b7f9e1c09 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文
第七十条　导游、领队违反本条例第四十一条第三款规定，涂改、出借或者出租导游证、领队证的，由旅游主管部门责令改正，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127c5093105dd := inBand 100000 500000
theorem rule_4028abcc61277793016127c5093105dd (fen : Nat) :
    fine_4028abcc61277793016127c5093105dd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127c5093105dd 99999, fine_4028abcc61277793016127c5093105dd 100000, fine_4028abcc61277793016127c5093105dd 500000, fine_4028abcc61277793016127c5093105dd 500001) =
    (false, true, true, false) := by decide

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文
第三十八条　违反本条例规定，为他人非法设置、使用无线电台（站）提供场所、设备等便利条件的，由无线电管理部门责令改正；拒不改正的，没收违法所得，可以并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819e48b493019eee3570bd5a4c := inBand 500000 3000000
theorem rule_ff8081819e48b493019eee3570bd5a4c (fen : Nat) :
    fine_ff8081819e48b493019eee3570bd5a4c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819e48b493019eee3570bd5a4c 499999, fine_ff8081819e48b493019eee3570bd5a4c 500000, fine_ff8081819e48b493019eee3570bd5a4c 3000000, fine_ff8081819e48b493019eee3570bd5a4c 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文
第五十七条　违反本条例第四十条的规定，营业性歌舞娱乐场所未在显著位置设置未成年人禁入标志的，由县级文化行政部门、公安机关依据法定职权责令改正，给予警告。
违反本条例第四十条的规定，营业性歌舞娱乐场所接纳未成年人进入的，由县级文化行政部门没收违法所得，并处以违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足一万元的，处以一万元以上三万元以下罚款；情节严重的，责令停业整顿。
违反本条例第四十条的规定，互联网上网服务营业场所接纳未成年人进入或者未在显著位置设置未成年人禁入标志的，由文化行政部门责令改正，给予警告，可以并处五千元以上一万五千元以下罚款；情节严重的，责令停业整顿直至吊销经营许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127c69c04076a := inBand 1000000 3000000
theorem rule_4028abcc61277793016127c69c04076a (fen : Nat) :
    fine_4028abcc61277793016127c69c04076a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c69c04076a 999999, fine_4028abcc61277793016127c69c04076a 1000000, fine_4028abcc61277793016127c69c04076a 3000000, fine_4028abcc61277793016127c69c04076a 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文
第五十三条　违反本条例第十九条第二款规定，重点管理非道路移动机械未按照规定进行信息编码登记的，由生态环境主管部门责令限期改正；逾期未改正的，处每台非道路移动机械一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819ff541ea01a06bb39ceb47df := inBand 100000 300000
theorem rule_ff8081819ff541ea01a06bb39ceb47df (fen : Nat) :
    fine_ff8081819ff541ea01a06bb39ceb47df fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff541ea01a06bb39ceb47df 99999, fine_ff8081819ff541ea01a06bb39ceb47df 100000, fine_ff8081819ff541ea01a06bb39ceb47df 300000, fine_ff8081819ff541ea01a06bb39ceb47df 300001) =
    (false, true, true, false) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文
第七条　交通运输主管部门收到备案材料后，对材料齐全且符合备案要求的，应当予以备案，编号归档；对材料不全或者不符合备案要求的，应当当场或者自收到备案材料之日起五日内一次性书面通知备案人需要补充的全部内容。
期限余量 · 「自收到备案材料之日起五日内」
-/
def left_ff8081817cbae136017ccb366aee5314 := remaining .day 5
theorem rule_ff8081817cbae136017ccb366aee5314 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccb366aee5314 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817cbae136017ccb366aee5314 .day 4, left_ff8081817cbae136017ccb366aee5314 .day 5, left_ff8081817cbae136017ccb366aee5314 .day 6, left_ff8081817cbae136017ccb366aee5314 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文
第四十条　村民委员会成员要求辞去职务的，应当以书面形式向村民委员会提出。村民委员会应当自收到书面材料之日起三十日内召开村民会议或者村民代表会议，讨论决定是否接受其辞职，并于五日内公布。
期限余量 · 「自收到书面材料之日起三十日内」
-/
def left_ff8081819e48b3aa019eee475d17029b := remaining .day 30
theorem rule_ff8081819e48b3aa019eee475d17029b (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019eee475d17029b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b3aa019eee475d17029b .day 29, left_ff8081819e48b3aa019eee475d17029b .day 30, left_ff8081819e48b3aa019eee475d17029b .day 31, left_ff8081819e48b3aa019eee475d17029b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文
第六十二条　违反本条例第三十七条第五款规定，存放、使用松材线虫病疫木的，由林业主管部门或者检疫防治机构予以没收并按规定处理，可以处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff808181927f09310192b2f2fcc90746 := inBand 20000 200000
theorem rule_ff808181927f09310192b2f2fcc90746 (fen : Nat) :
    fine_ff808181927f09310192b2f2fcc90746 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181927f09310192b2f2fcc90746 19999, fine_ff808181927f09310192b2f2fcc90746 20000, fine_ff808181927f09310192b2f2fcc90746 200000, fine_ff808181927f09310192b2f2fcc90746 200001) =
    (false, true, true, false) := by decide

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文
第四十六条　违反本条例规定，依法应当取得资质许可的检验检测机构未取得资质许可，从事检验检测活动的，由检验检测监督管理部门责令限期改正，没收违法所得，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff80818199e72c4f019a51ed98ec0c08 := inBand 3000000 10000000
theorem rule_ff80818199e72c4f019a51ed98ec0c08 (fen : Nat) :
    fine_ff80818199e72c4f019a51ed98ec0c08 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80818199e72c4f019a51ed98ec0c08 2999999, fine_ff80818199e72c4f019a51ed98ec0c08 3000000, fine_ff80818199e72c4f019a51ed98ec0c08 10000000, fine_ff80818199e72c4f019a51ed98ec0c08 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文
第二十二条　丧事承办人将骨灰临时寄存在殡仪馆，寄存期限届满后丧事承办人不办理续期或者领取手续的，殡仪馆应当书面通知丧事承办人前来办理手续，书面通知无法送达的应当在当地主要媒体公告。自通知、公告之日起两年内无人办理续期或者领取手续的，殡仪馆可以在向当地民政部门报告后，按照生态安葬方式安葬，并将相关影像资料存入业务档案。
无人认领的骨灰在殡仪馆存放超过两年的，殡仪馆应当在当地主要媒体发布公告通知认领，自公告之日起六十日内无人认领的，可以在向当地民政部门报告后，按照生态安葬方式安葬，并将相关资料存入业务档案。
期限余量 · 「自公告之日起六十日内」
-/
def left_ff8081817ca258e9017ca6d0db560d7c := remaining .day 60
theorem rule_ff8081817ca258e9017ca6d0db560d7c (used : Nat) :
    (∃ r : Int, left_ff8081817ca258e9017ca6d0db560d7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817ca258e9017ca6d0db560d7c .day 59, left_ff8081817ca258e9017ca6d0db560d7c .day 60, left_ff8081817ca258e9017ca6d0db560d7c .day 61, left_ff8081817ca258e9017ca6d0db560d7c .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文
第三十三条　机关、团体、企业事业单位拒绝完成本条例规定的民兵、预备役工作任务，阻挠公民履行义务的，由县级人民政府责令限期改正，并可以处五千元以上三万元以下罚款；对单位直接负责的主管人员和其他直接责任人员，依法给予行政处分。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127c87a6b095a := inBand 500000 3000000
theorem rule_4028abcc61277793016127c87a6b095a (fen : Nat) :
    fine_4028abcc61277793016127c87a6b095a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c87a6b095a 499999, fine_4028abcc61277793016127c87a6b095a 500000, fine_4028abcc61277793016127c87a6b095a 3000000, fine_4028abcc61277793016127c87a6b095a 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文
第六十条　违反本条例第二十三条第一款第一项、第三项、第四项、第六项规定的，由机场管理机构按照有关市容环境卫生管理法律、法规的规定实施行政处罚。
违反本条例第二十三条第一款第七项、第九项规定的，由机场管理机构责令改正，可以处以五十元以上二百元以下罚款。
除本条规定由机场管理机构实施行政处罚的行为外，对违反本条例第二十三条规定的其他行为，机场管理机构发现后应当予以制止，并及时告知或者送交有关行政管理部门处理。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc6127779301612825f0a06862 := inBand 5000 20000
theorem rule_4028abcc6127779301612825f0a06862 (fen : Nat) :
    fine_4028abcc6127779301612825f0a06862 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc6127779301612825f0a06862 4999, fine_4028abcc6127779301612825f0a06862 5000, fine_4028abcc6127779301612825f0a06862 20000, fine_4028abcc6127779301612825f0a06862 20001) =
    (false, true, true, false) := by decide

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文
第五十六条　人民法院应当严格落实立案登记制度，建立完善有案不立的投诉以及处置工作机制，加强诉讼服务规范化、标准化、智能化建设，深化案件繁简分流，依法及时立案、审理、执行，减轻民营经济组织诉讼负担，维护民营经济组织合法权益。
本省完善诉讼费用退付制度，优化退付流程，推动人民法院主动办理退付手续。需要向当事人退还诉讼费用的，人民法院应当自法律文书生效之日起十五日内退还有关当事人。
期限余量 · 「自法律文书生效之日起十五日内」
-/
def left_ff8081819c46f9bb019c97c7c12638b6 := remaining .day 15
theorem rule_ff8081819c46f9bb019c97c7c12638b6 (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019c97c7c12638b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819c46f9bb019c97c7c12638b6 .day 14, left_ff8081819c46f9bb019c97c7c12638b6 .day 15, left_ff8081819c46f9bb019c97c7c12638b6 .day 16, left_ff8081819c46f9bb019c97c7c12638b6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文
第三十四条　违反本条例第十八条、第十九条规定，出具虚假的气候可行性论证报告，或者进行气候可行性论证使用不符合国家气象技术标准的气象资料的，由气象主管机构责令改正，给予警告，并可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016128807b623a18 := inBand 1000000 5000000
theorem rule_4028abcc61277793016128807b623a18 (fen : Nat) :
    fine_4028abcc61277793016128807b623a18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128807b623a18 999999, fine_4028abcc61277793016128807b623a18 1000000, fine_4028abcc61277793016128807b623a18 5000000, fine_4028abcc61277793016128807b623a18 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文
第四十二条　违反本条例第三十条规定，不具备防雷装置检测单位资质或者超出资质等级范围从事检测活动的，由气象主管机构按照权限责令停止违法行为，没收违法所得，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081817cbae136017cc9bf5f5740e7 := inBand 5000000 10000000
theorem rule_ff8081817cbae136017cc9bf5f5740e7 (fen : Nat) :
    fine_ff8081817cbae136017cc9bf5f5740e7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817cbae136017cc9bf5f5740e7 4999999, fine_ff8081817cbae136017cc9bf5f5740e7 5000000, fine_ff8081817cbae136017cc9bf5f5740e7 10000000, fine_ff8081817cbae136017cc9bf5f5740e7 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文
第三十九条　违反本条例规定，有下列行为之一的，按照下列规定予以处罚：
（一）违反第二十一条第一款规定，船舶、设施遇险后，未履行报告义务的，由海事管理机构给予警告，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月直至吊销适任证书或者其他适任证件的处罚；
（二）违反第二十一条第三款规定，谎报或者故意夸大水上险情的，由海事管理机构处二千元以上二万元以下罚款，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月直至吊销适任证书或者其他适任证件的处罚；
（三）违反第二十三条第三款规定，发现误报水上险情不立即重新报告，采取措施消除影响的，由海事管理机构处一千元以上一万元以下罚款，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月直至吊销适任证书或者其他适任证件的处罚；
（四）违反第二十八条第二款规定，不服从水上搜救中心或者现场指挥人员协调和指挥的，由海事管理机构给予警告，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月直至吊销适任证书或者其他适任证件的处罚。
渔业船舶有前款规定的违法行为的，由海洋与渔业部门实施处罚。
误报、谎报、故意夸大水上险情未及时消除影响或者险情解除不报告的，由此发生的水上搜寻救助费用由当事人承担。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127cb76de0bcd := inBand 100000 1000000
theorem rule_4028abcc61277793016127cb76de0bcd (fen : Nat) :
    fine_4028abcc61277793016127cb76de0bcd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127cb76de0bcd 99999, fine_4028abcc61277793016127cb76de0bcd 100000, fine_4028abcc61277793016127cb76de0bcd 1000000, fine_4028abcc61277793016127cb76de0bcd 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文
第三十四条　违反本条例第十三条第二款、第三款规定，未采取有利于水土保持的种植方式和措施的，由水行政主管部门责令限期改正，采取补救措施，按照开垦面积，可以对个人处以每平方米二元以下罚款，对单位处以每平方米二元以上十元以下罚款。
罚款区间 · 「二元以上十元以下罚款」
-/
def fine_ff8081817cbae2b2017ccac97cda546a := inBand 200 1000
theorem rule_ff8081817cbae2b2017ccac97cda546a (fen : Nat) :
    fine_ff8081817cbae2b2017ccac97cda546a fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (fine_ff8081817cbae2b2017ccac97cda546a 199, fine_ff8081817cbae2b2017ccac97cda546a 200, fine_ff8081817cbae2b2017ccac97cda546a 1000, fine_ff8081817cbae2b2017ccac97cda546a 1001) =
    (false, true, true, false) := by decide

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文
第四十条　违反本条例第三十一条第二款规定，打捞单位或者个人未按照规定将有关情况向公安机关报告的，由公安机关给予警告，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161282cb3346fd8 := inBand 100000 500000
theorem rule_4028abcc612777930161282cb3346fd8 (fen : Nat) :
    fine_4028abcc612777930161282cb3346fd8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161282cb3346fd8 99999, fine_4028abcc612777930161282cb3346fd8 100000, fine_4028abcc612777930161282cb3346fd8 500000, fine_4028abcc612777930161282cb3346fd8 500001) =
    (false, true, true, false) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文
第四十一条　违反本条例规定，在水库管理范围内围垦，或者在坝体上植树的，由水行政主管部门责令停止违法行为，赔偿损失，采取补救措施，并处以一万元以上五万元以下罚款。
违反本条例规定，在水库管理范围内建设宾馆、饭店、酒店、度假村、疗养院或者进行房地产开发的，由水行政主管部门责令停止违法行为，限期改正，并处以二万元以上十万元以下罚款。
违反本条例规定，在坝体上修建码头、渠道的，由水行政主管部门责令停止违法行为，赔偿损失，采取补救措施，并处以一万元以上十万元以下罚款。
违反本条例规定，在坝体上烧烤，不听劝阻的，由水行政主管部门处以五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818793d8520187bb08f01441a3 := inBand 1000000 5000000
theorem rule_ff8081818793d8520187bb08f01441a3 (fen : Nat) :
    fine_ff8081818793d8520187bb08f01441a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818793d8520187bb08f01441a3 999999, fine_ff8081818793d8520187bb08f01441a3 1000000, fine_ff8081818793d8520187bb08f01441a3 5000000, fine_ff8081818793d8520187bb08f01441a3 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文
第三十三条　违反本条例第二十七条第一款规定的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并可以按照下列规定处以罚款：
（一）侵占监测场地、专用道路、测船码头等水文监测设施的，处以二千元以上一万元以下罚款；
（二）毁坏水文站房、水文缆道、监测井、水文通信设施等水文监测设施的，处以一万元以上五万元以下罚款；
（三）擅自使用、移动水文监测设施的，处以一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161288e84a144d9 := inBand 1000000 5000000
theorem rule_4028abcc612777930161288e84a144d9 (fen : Nat) :
    fine_4028abcc612777930161288e84a144d9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161288e84a144d9 999999, fine_4028abcc612777930161288e84a144d9 1000000, fine_4028abcc612777930161288e84a144d9 5000000, fine_4028abcc612777930161288e84a144d9 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文
第七十七条　违反本条例第二十一条规定，单位使用含磷洗涤用品的，由市场监督管理部门责令停止违法行为，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a06bb032da389a := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a06bb032da389a (fen : Nat) :
    fine_ff8081819ff54ab801a06bb032da389a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bb032da389a 199999, fine_ff8081819ff54ab801a06bb032da389a 200000, fine_ff8081819ff54ab801a06bb032da389a 1000000, fine_ff8081819ff54ab801a06bb032da389a 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文
第四十五条　违反本条例第二十九条第一款规定，混合、串通开采地下水的，责令停止违法行为，限期采取补救措施，并可以处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01953c1bdca547ef := inBand 500000 5000000
theorem rule_ff808181927f0e7b01953c1bdca547ef (fen : Nat) :
    fine_ff808181927f0e7b01953c1bdca547ef fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01953c1bdca547ef 499999, fine_ff808181927f0e7b01953c1bdca547ef 500000, fine_ff808181927f0e7b01953c1bdca547ef 5000000, fine_ff808181927f0e7b01953c1bdca547ef 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文
第七十条　违反本条例第四十九条第七项规定，在引航道内擅自打捞沉船、沉物的，责令限期改正，处以二千元以上一万元以下罚款；情节严重的，处以一万元以上五万元以下罚款。
违反本条例第四十九条第八项规定，在引航道内从事水上货物交易的，责令限期改正，可以处以二百元以上一千元以下罚款；情节严重的，处以一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f127601967b7f46801885 := inBand 1000000 5000000
theorem rule_ff808181927f127601967b7f46801885 (fen : Nat) :
    fine_ff808181927f127601967b7f46801885 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f127601967b7f46801885 999999, fine_ff808181927f127601967b7f46801885 1000000, fine_ff808181927f127601967b7f46801885 5000000, fine_ff808181927f127601967b7f46801885 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文
第四十七条　违反本条例第十八条第二款规定，擅自移动、损毁、掩盖界桩、标识牌的，由水行政主管部门责令停止违法行为，恢复原状，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a06bbd183d1626 := inBand 20000 200000
theorem rule_ff8081819ff54a6401a06bbd183d1626 (fen : Nat) :
    fine_ff8081819ff54a6401a06bbd183d1626 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bbd183d1626 19999, fine_ff8081819ff54a6401a06bbd183d1626 20000, fine_ff8081819ff54a6401a06bbd183d1626 200000, fine_ff8081819ff54a6401a06bbd183d1626 200001) =
    (false, true, true, false) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文
第三十一条　法律援助机构应当自收到法律援助申请之日起七日内进行审查。决定给予法律援助的，应当自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；决定不予法律援助的，应当书面告知申请人，并说明理由。
期限余量 · 「自作出决定之日起三日内」
-/
def left_ff808181927f09310192b2f7ae1a077c := remaining .day 3
theorem rule_ff808181927f09310192b2f7ae1a077c (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192b2f7ae1a077c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f09310192b2f7ae1a077c .day 2, left_ff808181927f09310192b2f7ae1a077c .day 3, left_ff808181927f09310192b2f7ae1a077c .day 4, left_ff808181927f09310192b2f7ae1a077c .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文
第五十一条　违反本条例第十四条第一款第一项规定，在洪泽湖保护范围内弃置废弃船只的，由相关县（区）人民政府指定的部门责令违法者限期清除；逾期不清除的，代为清除，所需费用由违法者承担；违法者无法确定的，组织清除。
违反本条例第十四条第一款第一项规定，在洪泽湖保护范围内擅自弃置清淤弃土的，由相关县级以上地方人民政府水行政主管部门责令停止违法行为，限期清除，可以处一万元以上五万元以下罚款；逾期不清除的，代为清除，所需费用由违法者承担。
违反本条例第十四条第一款第四项规定，在洪泽湖保护范围内设置住家船、餐饮船的，由相关县（区）人民政府指定的部门责令限期拖离或者拆除，逾期不拖离的，予以拖离；不能拖离或者逾期不拆除的，代为拆除，所需费用由违法者承担，可以处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a06bbae774391a := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a06bbae774391a (fen : Nat) :
    fine_ff8081819ff54ab801a06bbae774391a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bbae774391a 999999, fine_ff8081819ff54ab801a06bbae774391a 1000000, fine_ff8081819ff54ab801a06bbae774391a 5000000, fine_ff8081819ff54ab801a06bbae774391a 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文
第五十八条　违反本条例第十条第一款规定，未使用国家规定的测绘系统和测绘基准从事测绘地理信息活动的，由测绘地理信息主管部门责令改正；拒不改正的，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5bb617a3f0f0161c5a7de120594 := inBand 1000000 10000000
theorem rule_2c90e5bb617a3f0f0161c5a7de120594 (fen : Nat) :
    fine_2c90e5bb617a3f0f0161c5a7de120594 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5bb617a3f0f0161c5a7de120594 999999, fine_2c90e5bb617a3f0f0161c5a7de120594 1000000, fine_2c90e5bb617a3f0f0161c5a7de120594 10000000, fine_2c90e5bb617a3f0f0161c5a7de120594 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文
第十条　海洋功能区划应当自批准之日起二十个工作日内向社会公布，但涉及国家秘密的部分除外。
修改后的海洋功能区划应当按照前款规定向社会公布。
单位和个人需要查阅海洋功能区划的，自然资源行政主管部门应当提供便利。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff80808175265dd40176d160256f48a5 := remaining .workday 20
theorem rule_ff80808175265dd40176d160256f48a5 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176d160256f48a5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808175265dd40176d160256f48a5 .workday 19, left_ff80808175265dd40176d160256f48a5 .workday 20, left_ff80808175265dd40176d160256f48a5 .workday 21, left_ff80808175265dd40176d160256f48a5 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文
第三十六条　违反本条例第三十条规定，未采取铅封措施的，由海事管理机构或者渔业渔政主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06bb249bb38d0 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a06bb249bb38d0 (fen : Nat) :
    fine_ff8081819ff54ab801a06bb249bb38d0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bb249bb38d0 499999, fine_ff8081819ff54ab801a06bb249bb38d0 500000, fine_ff8081819ff54ab801a06bb249bb38d0 2000000, fine_ff8081819ff54ab801a06bb249bb38d0 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文
第二十条　经营者因提供的商品或者服务不符合质量要求履行修理义务的，应当自收到商品之日起三十日内完成，并向消费者出具修理记录。无正当理由到期未完成修理的，经营者应当按照消费者的要求退货或者更换。
期限余量 · 「自收到商品之日起三十日内」
-/
def left_ff80818199e72c4f019a520c49ed0d11 := remaining .day 30
theorem rule_ff80818199e72c4f019a520c49ed0d11 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a520c49ed0d11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a520c49ed0d11 .day 29, left_ff80818199e72c4f019a520c49ed0d11 .day 30, left_ff80818199e72c4f019a520c49ed0d11 .day 31, left_ff80818199e72c4f019a520c49ed0d11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文
第八十六条　城市轨道交通运营单位未按照规定配备灭火救援装备、器材的，由消防救援机构责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181864a5d91018653f61bbd4f61 := inBand 500000 5000000
theorem rule_ff808181864a5d91018653f61bbd4f61 (fen : Nat) :
    fine_ff808181864a5d91018653f61bbd4f61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181864a5d91018653f61bbd4f61 499999, fine_ff808181864a5d91018653f61bbd4f61 500000, fine_ff808181864a5d91018653f61bbd4f61 5000000, fine_ff808181864a5d91018653f61bbd4f61 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文
第四十八条　违反本条例第二十三条第二项规定，在渔业港口水域内弃置废旧船舶的，由县级以上地方人民政府渔业渔政主管部门责令限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819e48b3aa019eee403f840242 := inBand 1000000 5000000
theorem rule_ff8081819e48b3aa019eee403f840242 (fen : Nat) :
    fine_ff8081819e48b3aa019eee403f840242 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819e48b3aa019eee403f840242 999999, fine_ff8081819e48b3aa019eee403f840242 1000000, fine_ff8081819e48b3aa019eee403f840242 5000000, fine_ff8081819e48b3aa019eee403f840242 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文
第三十九条　有下列行为之一的，由县级以上地方人民政府渔业渔政主管部门或者所属的渔政渔港监督管理机构按照下列规定处罚：
（一）在国有的水域、滩涂从事养殖生产未依法取得养殖证的，或者擅自变更养殖证许可的生产范围和场所的，责令限期改正，补办养殖证或者拆除养殖设施并恢复原状；逾期不改正的，依法强制拆除、代为恢复原状，所需费用由违法者承担。
（二）涂改、买卖、出租养殖证的，没收违法所得，吊销养殖证，并可以处一千元以上五千元以下的罚款。
（三）未经批准在海珍品保护区捕捞的，依照《中华人民共和国渔业法》第七十八条第一款第一项规定处罚。
（四）船舶进出渔港不按照规定向渔政渔港监督管理机构报告或者拒不服从调度的，依照《中华人民共和国渔业法》第七十四条第三项规定处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819e48b3aa019eee3fa133023a := inBand 100000 500000
theorem rule_ff8081819e48b3aa019eee3fa133023a (fen : Nat) :
    fine_ff8081819e48b3aa019eee3fa133023a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819e48b3aa019eee3fa133023a 99999, fine_ff8081819e48b3aa019eee3fa133023a 100000, fine_ff8081819e48b3aa019eee3fa133023a 500000, fine_ff8081819e48b3aa019eee3fa133023a 500001) =
    (false, true, true, false) := by decide

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文
第五十条　违反本条例第十九条规定，建设项目擅自占用省级重要湿地的，由林业等主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，依法申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a06bc67bb04853 := inBand 50000 200000
theorem rule_ff8081819ff541ea01a06bc67bb04853 (fen : Nat) :
    fine_ff8081819ff541ea01a06bc67bb04853 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a06bc67bb04853 49999, fine_ff8081819ff541ea01a06bc67bb04853 50000, fine_ff8081819ff541ea01a06bc67bb04853 200000, fine_ff8081819ff541ea01a06bc67bb04853 200001) =
    (false, true, true, false) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文
第十六条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况按照国家有关规定报燃气主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff808181927f0e7b01953c29103a4a11 := remaining .day 15
theorem rule_ff808181927f0e7b01953c29103a4a11 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01953c29103a4a11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01953c29103a4a11 .day 14, left_ff808181927f0e7b01953c29103a4a11 .day 15, left_ff808181927f0e7b01953c29103a4a11 .day 16, left_ff808181927f0e7b01953c29103a4a11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文
第四十七条　从事病媒生物预防控制服务的机构应当自注册登记之日起七日内，向所在地爱卫办备案。
病媒生物预防控制服务机构的从业人员应当经培训合格，具备相应的知识和技能。
期限余量 · 「自注册登记之日起七日内」
-/
def left_4028abcc61277793016127c6ee1707c3 := remaining .day 7
theorem rule_4028abcc61277793016127c6ee1707c3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c6ee1707c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127c6ee1707c3 .day 6, left_4028abcc61277793016127c6ee1707c3 .day 7, left_4028abcc61277793016127c6ee1707c3 .day 8, left_4028abcc61277793016127c6ee1707c3 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文
第四十四条　业主委员会应当与业主大会选聘的物业服务企业签订物业服务合同。
物业服务企业应当自物业服务合同签订之日起三十日内，将物业服务合同报物业所在地的县（市、区）物业管理行政主管部门、街道办事处（乡镇人民政府）备案。
期限余量 · 「自物业服务合同签订之日起三十日内」
-/
def left_ff8081817cbae136017ccb1bc36f505e := remaining .day 30
theorem rule_ff8081817cbae136017ccb1bc36f505e (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017ccb1bc36f505e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cbae136017ccb1bc36f505e .day 29, left_ff8081817cbae136017ccb1bc36f505e .day 30, left_ff8081817cbae136017ccb1bc36f505e .day 31, left_ff8081817cbae136017ccb1bc36f505e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文
第四十四条　违反本条例第十四条规定，特种设备使用单位重新启用暂停使用的特种设备未按照规定进行检验的，由特种设备安全监督管理部门责令停止使用并限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817a332fe2017a36c0026c0348 := inBand 2000000 10000000
theorem rule_ff8081817a332fe2017a36c0026c0348 (fen : Nat) :
    fine_ff8081817a332fe2017a36c0026c0348 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817a332fe2017a36c0026c0348 1999999, fine_ff8081817a332fe2017a36c0026c0348 2000000, fine_ff8081817a332fe2017a36c0026c0348 10000000, fine_ff8081817a332fe2017a36c0026c0348 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文
第三十四条　临床用血的包装、储存、运输，不符合国家规定的卫生标准和要求的，由县级以上地方卫生健康行政部门责令改正，给予警告，可以并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817a332fe2017a36aa622b02b9 := inBand 100000 1000000
theorem rule_ff8081817a332fe2017a36aa622b02b9 (fen : Nat) :
    fine_ff8081817a332fe2017a36aa622b02b9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817a332fe2017a36aa622b02b9 99999, fine_ff8081817a332fe2017a36aa622b02b9 100000, fine_ff8081817a332fe2017a36aa622b02b9 1000000, fine_ff8081817a332fe2017a36aa622b02b9 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文
第二十六条　生产经营单位违反本条例第二十一条规定，未将安全风险管控措施落实情况纳入安全生产检查内容的，由负有安全生产监督管理职责的部门责令限期改正；逾期未改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181905e69170190729eeef53bcc := inBand 100000 500000
theorem rule_ff808181905e69170190729eeef53bcc (fen : Nat) :
    fine_ff808181905e69170190729eeef53bcc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181905e69170190729eeef53bcc 99999, fine_ff808181905e69170190729eeef53bcc 100000, fine_ff808181905e69170190729eeef53bcc 500000, fine_ff808181905e69170190729eeef53bcc 500001) =
    (false, true, true, false) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文
第八十二条　违反本条例第二十条第三款规定，为被检查者提供生产经营场所的单位或者个人不予配合的，由生态环境主管部门或者其他负有生态环境保护监督管理职责的部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a06ba78e1b1563 := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a06ba78e1b1563 (fen : Nat) :
    fine_ff8081819ff54a6401a06ba78e1b1563 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06ba78e1b1563 199999, fine_ff8081819ff54a6401a06ba78e1b1563 200000, fine_ff8081819ff54a6401a06ba78e1b1563 2000000, fine_ff8081819ff54a6401a06ba78e1b1563 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文
第三十五条　违反本条例规定，涉水产品生产经营者伪造、变造或者冒用卫生许可批准文件、卫生安全检验报告，或者使用国家禁用的有毒有害原材料或者回收的废旧材料生产涉水产品的，由卫生健康（疾病预防控制）部门责令改正，没收违法所得，并处三万元以上十万元以下罚款；已取得卫生许可的，原发证部门可以吊销卫生许可。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0192b2eb9c0f72d6 := inBand 3000000 10000000
theorem rule_ff808181927f0e7b0192b2eb9c0f72d6 (fen : Nat) :
    fine_ff808181927f0e7b0192b2eb9c0f72d6 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0192b2eb9c0f72d6 2999999, fine_ff808181927f0e7b0192b2eb9c0f72d6 3000000, fine_ff808181927f0e7b0192b2eb9c0f72d6 10000000, fine_ff808181927f0e7b0192b2eb9c0f72d6 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文
第四十八条　供电企业应当在全省范围内合理布置抢修力量，对供电故障及时抢修，尽快恢复正常供电。供电企业工作人员到达现场抢修的时限，自接到报修之时起，城区范围内不超过四十五分钟，农村地区不超过九十分钟。因天气、交通等特殊原因无法在规定时限内到达现场的，应当向用户说明原因，并尽快到达现场。
对用户的投诉，供电企业应当自接到投诉之日起七个工作日内提出处理意见，并答复用户。
期限余量 · 「自接到投诉之日起七个工作日内」
-/
def left_ff8080816fbc57c101703c67cee753a2 := remaining .workday 7
theorem rule_ff8080816fbc57c101703c67cee753a2 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101703c67cee753a2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8080816fbc57c101703c67cee753a2 .workday 6, left_ff8080816fbc57c101703c67cee753a2 .workday 7, left_ff8080816fbc57c101703c67cee753a2 .workday 8, left_ff8080816fbc57c101703c67cee753a2 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文
第四十条　知识产权权利人认为其知识产权受到侵害的，有权通知电子商务平台经营者采取删除、屏蔽、断开链接、终止交易和服务等必要措施。通知应当包括构成侵权的初步证据及权利人的真实信息。
电子商务平台经营者接到通知后，应当根据构成侵权的初步证据和服务类型采取必要措施，并将该通知转送平台内经营者。平台内经营者接到转送的通知后，可以向电子商务平台经营者提交不存在侵权行为的声明。声明应当包括不存在侵权行为的初步证据。
电子商务平台经营者应当自采取有关措施之日起一个工作日内，公示通知、声明及处理结果。
期限余量 · 「自采取有关措施之日起一个工作日内」
-/
def left_ff8081817e9b1ec8017efb5e763668f8 := remaining .workday 1
theorem rule_ff8081817e9b1ec8017efb5e763668f8 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017efb5e763668f8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081817e9b1ec8017efb5e763668f8 .workday 0, left_ff8081817e9b1ec8017efb5e763668f8 .workday 1, left_ff8081817e9b1ec8017efb5e763668f8 .workday 2, left_ff8081817e9b1ec8017efb5e763668f8 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第九条　缴费单位应当按照国家规定向当地社会保险经办机构办理社会保险登记。社会保险经办机构应当及时向税务机关提供缴费单位社会保险登记以及缴费申报情况，税务机关应当根据相关信息与缴费单位建立缴费关系。
缴费单位依照国家和省人民政府规定改制的，社会保险关系不变；缴费单位应当自市场监督管理部门办理变更登记之日起三十日内，到社会保险经办机构办理变更社会保险登记手续。
缴费单位办理社会保险注销时，应当到税务机关结清应当缴纳的社会保险费后，再依法办理注销手续。
期限余量 · 「自市场监督管理部门办理变更登记之日起三十日内」
-/
def left_ff80808174a08a160174bf48e3b51160 := remaining .day 30
theorem rule_ff80808174a08a160174bf48e3b51160 (used : Nat) :
    (∃ r : Int, left_ff80808174a08a160174bf48e3b51160 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808174a08a160174bf48e3b51160 .day 29, left_ff80808174a08a160174bf48e3b51160 .day 30, left_ff80808174a08a160174bf48e3b51160 .day 31, left_ff80808174a08a160174bf48e3b51160 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文
第六十五条　影响信用主体信用状况的具有法律效力的文书被依法撤销、变更或者确认无效的，原信用信息提供单位应当自撤销、变更或者确认无效的法律文书生效之日起五个工作日内告知公共信用信息工作机构，公共信用信息工作机构应当在两个工作日内撤销或者变更该信用信息。
期限余量 · 「自撤销、变更或者确认无效的法律文书生效之日起五个工作日内」
-/
def left_ff808181927f127601953c237e762036 := remaining .workday 5
theorem rule_ff808181927f127601953c237e762036 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601953c237e762036 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f127601953c237e762036 .workday 4, left_ff808181927f127601953c237e762036 .workday 5, left_ff808181927f127601953c237e762036 .workday 6, left_ff808181927f127601953c237e762036 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文
第十九条　社区矫正对象到社区矫正机构报到时，社区矫正机构应当核对法律文书、核实身份、办理登记接收手续、建立档案。
委托司法所承担社区矫正相关工作的，社区矫正机构接收社区矫正对象后，通知社区矫正对象在报到后三个工作日内到受委托的司法所接受社区矫正。
期限余量 · 「三个工作日内」
-/
def left_ff8081818b6b8423018b6e9b0880069d := remaining .workday 3
theorem rule_ff8081818b6b8423018b6e9b0880069d (used : Nat) :
    (∃ r : Int, left_ff8081818b6b8423018b6e9b0880069d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818b6b8423018b6e9b0880069d .workday 2, left_ff8081818b6b8423018b6e9b0880069d .workday 3, left_ff8081818b6b8423018b6e9b0880069d .workday 4, left_ff8081818b6b8423018b6e9b0880069d .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第二十六条　房屋出租人应当如实登记承租人的个人信息，并自租赁协议签订之日起七日内，将登记信息向所在地公安派出所报告；发现出租房屋内有贩卖、吸食、注射毒品等违法犯罪活动的，应当立即向公安机关报告。
期限余量 · 「自租赁协议签订之日起七日内」
-/
def left_ff8080816eb1afb8016ebb086c0c74f8 := remaining .day 7
theorem rule_ff8080816eb1afb8016ebb086c0c74f8 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb086c0c74f8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ebb086c0c74f8 .day 6, left_ff8080816eb1afb8016ebb086c0c74f8 .day 7, left_ff8080816eb1afb8016ebb086c0c74f8 .day 8, left_ff8080816eb1afb8016ebb086c0c74f8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文
第四十七条　违反本条例第七条第二款规定，未经批准采集或者采伐国家、省重点保护的天然种质资源的，由县级以上地方人民政府农业、林业主管部门责令停止违法行为，没收种质资源和违法所得，并处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8080816fbc57c101705afe58826701 := inBand 500000 5000000
theorem rule_ff8080816fbc57c101705afe58826701 (fen : Nat) :
    fine_ff8080816fbc57c101705afe58826701 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c101705afe58826701 499999, fine_ff8080816fbc57c101705afe58826701 500000, fine_ff8080816fbc57c101705afe58826701 5000000, fine_ff8080816fbc57c101705afe58826701 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文
第五十六条　违反本条例第十条第二款规定，粮食收购企业未按照规定备案或者提供虚假备案信息的，由粮食部门责令改正，给予警告；拒不改正的，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808181927f127601953c26e57f2101 := inBand 2000000 5000000
theorem rule_ff808181927f127601953c26e57f2101 (fen : Nat) :
    fine_ff808181927f127601953c26e57f2101 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181927f127601953c26e57f2101 1999999, fine_ff808181927f127601953c26e57f2101 2000000, fine_ff808181927f127601953c26e57f2101 5000000, fine_ff808181927f127601953c26e57f2101 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第二十九条　政府统计调查对象可以通过签订合同，委托民间统计调查组织代理统计调查活动。委托合同应当自签订之日起十个工作日内，由委托方报所在地县（市、区）人民政府统计机构备案。
期限余量 · 「自签订之日起十个工作日内」
-/
def left_ff808181a1440cda01a199ac5d7f7701 := remaining .workday 10
theorem rule_ff808181a1440cda01a199ac5d7f7701 (used : Nat) :
    (∃ r : Int, left_ff808181a1440cda01a199ac5d7f7701 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181a1440cda01a199ac5d7f7701 .workday 9, left_ff808181a1440cda01a199ac5d7f7701 .workday 10, left_ff808181a1440cda01a199ac5d7f7701 .workday 11, left_ff808181a1440cda01a199ac5d7f7701 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第五十六条　违反本条例规定，监理单位未根据绿色建筑标准和施工图设计文件编制绿色建筑监理方案并实施监理的，由建设主管部门责令限期改正，并处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff808181927f127601953c288b012159 := inBand 10000000 30000000
theorem rule_ff808181927f127601953c288b012159 (fen : Nat) :
    fine_ff808181927f127601953c288b012159 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff808181927f127601953c288b012159 9999999, fine_ff808181927f127601953c288b012159 10000000, fine_ff808181927f127601953c288b012159 30000000, fine_ff808181927f127601953c288b012159 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文
第三十三条　违反本条例第十七条规定，损毁周边耕地耕作层的，由县级以上地方人民政府农业行政主管部门责令限期修复；逾期未修复的，由县级以上地方人民政府农业行政主管部门组织修复，修复费用由当事人承担，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127cc99dd0ceb := inBand 200000 1000000
theorem rule_4028abcc61277793016127cc99dd0ceb (fen : Nat) :
    fine_4028abcc61277793016127cc99dd0ceb fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127cc99dd0ceb 199999, fine_4028abcc61277793016127cc99dd0ceb 200000, fine_4028abcc61277793016127cc99dd0ceb 1000000, fine_4028abcc61277793016127cc99dd0ceb 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文
第四十条　职业健康检查机构和职业病诊断机构应当按照国家和省有关规定进行备案。备案机关应当向社会公布备案的机构名单、地址以及检查、诊断的类别、项目等信息。
职业健康检查机构和职业病诊断机构对其备案信息的真实性、准确性、合法性负责。备案信息发生变化的，应当自信息发生变化之日起十个工作日内办理变更手续。
职业健康检查机构和职业病诊断机构不再提供职业健康检查、职业病诊断服务的，应当向备案机关申请取消备案。
职业健康检查机构和职业病诊断机构应当保证其持续符合备案条件。不再符合备案条件的，应当向备案机关申请取消备案；未申请取消的，由卫生健康部门责令暂停提供职业健康检查、职业病诊断服务，限期改正；逾期不改正的，责令停止提供职业健康检查、职业病诊断服务，并向社会公布。
期限余量 · 「自信息发生变化之日起十个工作日内」
-/
def left_ff8081818d736ac1018dc41bd557678f := remaining .workday 10
theorem rule_ff8081818d736ac1018dc41bd557678f (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018dc41bd557678f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818d736ac1018dc41bd557678f .workday 9, left_ff8081818d736ac1018dc41bd557678f .workday 10, left_ff8081818d736ac1018dc41bd557678f .workday 11, left_ff8081818d736ac1018dc41bd557678f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文
第三十三条　违反本条例第十条第一款规定，公用物品和器具不符合国家卫生标准和要求的，由县级以上卫生行政部门责令限期改正，可以处五百元以上二万元以下的罚款；情节严重的，可以吊销卫生许可证。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016127d0b0ce1063 := inBand 50000 2000000
theorem rule_4028abcc61277793016127d0b0ce1063 (fen : Nat) :
    fine_4028abcc61277793016127d0b0ce1063 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127d0b0ce1063 49999, fine_4028abcc61277793016127d0b0ce1063 50000, fine_4028abcc61277793016127d0b0ce1063 2000000, fine_4028abcc61277793016127d0b0ce1063 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第四十二条　违反本条例第二十三条规定，公共供水企业自用水率或者管网漏损率超过国家和行业标准的，由水行政主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818194a5cf2901953c2981ec6299 := inBand 1000000 3000000
theorem rule_ff80818194a5cf2901953c2981ec6299 (fen : Nat) :
    fine_ff80818194a5cf2901953c2981ec6299 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818194a5cf2901953c2981ec6299 999999, fine_ff80818194a5cf2901953c2981ec6299 1000000, fine_ff80818194a5cf2901953c2981ec6299 3000000, fine_ff80818194a5cf2901953c2981ec6299 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文
第五十一条　违反本条例第三十九条第一项规定，转让国家明令淘汰的设备的，由节能主管部门处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081817cbadfae017ccaeaee704d2c := inBand 2000000 5000000
theorem rule_ff8081817cbadfae017ccaeaee704d2c (fen : Nat) :
    fine_ff8081817cbadfae017ccaeaee704d2c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817cbadfae017ccaeaee704d2c 1999999, fine_ff8081817cbadfae017ccaeaee704d2c 2000000, fine_ff8081817cbadfae017ccaeaee704d2c 5000000, fine_ff8081817cbadfae017ccaeaee704d2c 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第一百四十五条　行政机关应当自受理申请之日起六十日内作出行政裁决；情况复杂的，经本行政机关负责人批准，可以适当延长办理期限，但延长期限不得超过三十日，并告知当事人。法律、法规对行政裁决期限另有规定的除外。
期限余量 · 「自受理申请之日起六十日内」
-/
def left_ff80818182d99bf60182edacac912ca8 := remaining .day 60
theorem rule_ff80818182d99bf60182edacac912ca8 (used : Nat) :
    (∃ r : Int, left_ff80818182d99bf60182edacac912ca8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818182d99bf60182edacac912ca8 .day 59, left_ff80818182d99bf60182edacac912ca8 .day 60, left_ff80818182d99bf60182edacac912ca8 .day 61, left_ff80818182d99bf60182edacac912ca8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第四十二条　违反本条例规定，中介机构从业人员在未承办业务的报告上签名、盖章，或者中介机构使用未承办业务人员的签名、印章出具报告的，由财政部门、有关部门按照职责分工责令限期改正，给予警告，可以并处三千元以上三万元以下罚款，有违法所得的，没收违法所得。资产评估从业人员在未承办业务的报告上签名、盖章的，依照《中华人民共和国资产评估法》的规定予以处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081819c46fcc5019c93ef10d00c72 := inBand 300000 3000000
theorem rule_ff8081819c46fcc5019c93ef10d00c72 (fen : Nat) :
    fine_ff8081819c46fcc5019c93ef10d00c72 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c93ef10d00c72 299999, fine_ff8081819c46fcc5019c93ef10d00c72 300000, fine_ff8081819c46fcc5019c93ef10d00c72 3000000, fine_ff8081819c46fcc5019c93ef10d00c72 3000001) =
    (false, true, true, false) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第三十条　违反本条例第十三条、第十五条规定的，责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足二千元的，可以并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181927f127601953c2469312074 := inBand 200000 500000
theorem rule_ff808181927f127601953c2469312074 (fen : Nat) :
    fine_ff808181927f127601953c2469312074 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181927f127601953c2469312074 199999, fine_ff808181927f127601953c2469312074 200000, fine_ff808181927f127601953c2469312074 500000, fine_ff808181927f127601953c2469312074 500001) =
    (false, true, true, false) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第三十六条　违反本条例第十一条第二款规定，发现异常情况未按照规定向生态环境主管部门报告的，由生态环境主管部门责令限期改正，可以处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a06bb6d4c13901 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a06bb6d4c13901 (fen : Nat) :
    fine_ff8081819ff54ab801a06bb6d4c13901 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bb6d4c13901 499999, fine_ff8081819ff54ab801a06bb6d4c13901 500000, fine_ff8081819ff54ab801a06bb6d4c13901 2000000, fine_ff8081819ff54ab801a06bb6d4c13901 2000001) =
    (false, true, true, false) := by decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文
第四十五条　违反本条例第三十五条第一款、第二款规定，有下列情形之一的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款：
（一）在通榆河一级保护区内新建、扩建规模化畜禽养殖场、规模化养殖池塘；
（二）在通榆河一级保护区河道内从事网箱、围网渔业养殖；
（三）在通榆河一级保护区、二级保护区河道内设置经营性餐饮设施。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a06b9cdd6514fb := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a06b9cdd6514fb (fen : Nat) :
    fine_ff8081819ff54a6401a06b9cdd6514fb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06b9cdd6514fb 1999999, fine_ff8081819ff54a6401a06b9cdd6514fb 2000000, fine_ff8081819ff54a6401a06b9cdd6514fb 10000000, fine_ff8081819ff54a6401a06b9cdd6514fb 10000001) =
    (false, true, true, false) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第七十五条　当事人收到公安机关交通管理部门违法行为处理通知书或者行政强制措施凭证后，应当在十五日内接受调查、处理。
当事人逾期未接受调查、处理，且违法事实清楚、证据确凿的，公安机关交通管理部门依法告知当事人拟作出的行政处罚决定的内容、事实、理由、依据以及依法享有的权利；当事人未在告知后三十日内接受处理且未申请延期处理的，公安机关交通管理部门可以在本部门互联网平台予以公告，公告期为七个工作日；公告期满当事人未提出申辩的，公安机关交通管理部门可以依法作出行政处罚决定。
期限余量 · 「三十日内」
-/
def left_ff8081818a22132f018a24f073b103fe := remaining .day 30
theorem rule_ff8081818a22132f018a24f073b103fe (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a24f073b103fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a22132f018a24f073b103fe .day 29, left_ff8081818a22132f018a24f073b103fe .day 30, left_ff8081818a22132f018a24f073b103fe .day 31, left_ff8081818a22132f018a24f073b103fe .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第七十一条　违反本条例第四十条第一款规定，网络货运经营者未按照国家有关规定上传运单数据的，由交通运输主管部门责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181905e691701907296f8973b89 := inBand 100000 300000
theorem rule_ff808181905e691701907296f8973b89 (fen : Nat) :
    fine_ff808181905e691701907296f8973b89 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181905e691701907296f8973b89 99999, fine_ff808181905e691701907296f8973b89 100000, fine_ff808181905e691701907296f8973b89 300000, fine_ff808181905e691701907296f8973b89 300001) =
    (false, true, true, false) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第十九条　机关、团体、企业事业单位等组织依法设立以及居民住宅建成后，相关组织或者居民住宅的建设单位应当到邮政企业办理邮件投递登记手续。
对具备通邮条件的，邮政企业应当自用户办理邮件投递登记手续之日起五日内安排投递。
用户变更名称、投递地址的，应当在变更前十日书面通知邮政企业或者其分支机构。用户未及时通知造成邮件无法投递的，邮政企业不承担责任。变更后的地址不具备通邮条件的，用户应当与邮政企业协商，由邮政企业将邮件投递至指定的邮件代收点。
期限余量 · 「自用户办理邮件投递登记手续之日起五日内」
-/
def left_ff808181971b86bf0197c3c853c10eec := remaining .day 5
theorem rule_ff808181971b86bf0197c3c853c10eec (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197c3c853c10eec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181971b86bf0197c3c853c10eec .day 4, left_ff808181971b86bf0197c3c853c10eec .day 5, left_ff808181971b86bf0197c3c853c10eec .day 6, left_ff808181971b86bf0197c3c853c10eec .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文
第三十五条　违反本条例第二十六条规定，外国人未经批准对省重点和三有保护野生动物从事野外考察、标本采集或者在野外拍摄影视、录像等活动的，由县级以上地方人民政府野生动物保护主管部门没收考察、拍摄的资料以及所获标本，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a06bc55f8a164b := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a06bc55f8a164b (fen : Nat) :
    fine_ff8081819ff54a6401a06bc55f8a164b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bc55f8a164b 999999, fine_ff8081819ff54a6401a06bc55f8a164b 1000000, fine_ff8081819ff54a6401a06bc55f8a164b 5000000, fine_ff8081819ff54a6401a06bc55f8a164b 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第六十一条　违反本条例第四十四条第一款规定，干扰铁路运营指挥调度无线电频率正常使用的，由无线电管理部门责令改正，拒不改正的，没收产生有害干扰的设备，并处以二十万元以上五十万元以下罚款，吊销无线电台执照。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081817e008c43017e0a1df89122be := inBand 20000000 50000000
theorem rule_ff8081817e008c43017e0a1df89122be (fen : Nat) :
    fine_ff8081817e008c43017e0a1df89122be fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081817e008c43017e0a1df89122be 19999999, fine_ff8081817e008c43017e0a1df89122be 20000000, fine_ff8081817e008c43017e0a1df89122be 50000000, fine_ff8081817e008c43017e0a1df89122be 50000001) =
    (false, true, true, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第五十九条　违反本条例第二十五条第二款规定，在水上以过驳方式储存船舶洗舱水、含油类污染物的，由海事管理机构责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06bc764374857 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a06bc764374857 (fen : Nat) :
    fine_ff8081819ff541ea01a06bc764374857 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06bc764374857 199999, fine_ff8081819ff541ea01a06bc764374857 200000, fine_ff8081819ff541ea01a06bc764374857 1000000, fine_ff8081819ff541ea01a06bc764374857 1000001) =
    (false, true, true, false) := by decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文
第四十条　违反本条例第十五条规定，在湖泊、湖荡内圈圩养殖的，责令停止违法行为，恢复原状或者采取其他补救措施，并可以处以一千元以上一万元以下的罚款；情节严重的，处以一万元以上五万元以下的罚款。既不恢复原状又不采取其他补救措施的，由水行政主管部门指定单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06bbc37603934 := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a06bbc37603934 (fen : Nat) :
    fine_ff8081819ff54ab801a06bbc37603934 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bbc37603934 999999, fine_ff8081819ff54ab801a06bbc37603934 1000000, fine_ff8081819ff54ab801a06bbc37603934 5000000, fine_ff8081819ff54ab801a06bbc37603934 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文
第五十三条　违反本条例第二十二条规定，未按照抗震设防要求进行抗震设防的，由县级以上地方人民政府负责管理地震工作的部门责令限期改正；逾期不改正的，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_4028abcc6127779301612892517e48f1 := inBand 3000000 30000000
theorem rule_4028abcc6127779301612892517e48f1 (fen : Nat) :
    fine_4028abcc6127779301612892517e48f1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_4028abcc6127779301612892517e48f1 2999999, fine_4028abcc6127779301612892517e48f1 3000000, fine_4028abcc6127779301612892517e48f1 30000000, fine_4028abcc6127779301612892517e48f1 30000001) =
    (false, true, true, false) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第三十六条　用人单位应当自集体合同生效之日起十日内，以公告栏、书面文本、电子邮件、本单位网站等方式向全体职工公布。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_ff808181864a5e45018653e0c67f43bf := remaining .day 10
theorem rule_ff808181864a5e45018653e0c67f43bf (used : Nat) :
    (∃ r : Int, left_ff808181864a5e45018653e0c67f43bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181864a5e45018653e0c67f43bf .day 9, left_ff808181864a5e45018653e0c67f43bf .day 10, left_ff808181864a5e45018653e0c67f43bf .day 11, left_ff808181864a5e45018653e0c67f43bf .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第十条　境外组织或者个人在本省进行非物质文化遗产调查，应当向省人民政府文化主管部门提出申请，载明调查的内容、对象、时间、地点、调查组织或者人员等情况。省人民政府文化主管部门应当自受理申请之日起十五日内作出是否批准的书面决定；获得批准的申请人应当将批准文件送交调查所在地人民政府文化主管部门后，方可开展调查活动。境外组织或者个人应当自调查结束之日起十五日内，向省人民政府文化主管部门提交调查报告和调查中取得的资料复制件、实物图片。
境外组织在本省进行非物质文化遗产调查，应当与本省非物质文化遗产学术研究机构或者保护工作机构合作进行。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_4028abcc6127779301612836de547662 := remaining .day 15
theorem rule_4028abcc6127779301612836de547662 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612836de547662 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612836de547662 .day 14, left_4028abcc6127779301612836de547662 .day 15, left_4028abcc6127779301612836de547662 .day 16, left_4028abcc6127779301612836de547662 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文
第三十一条　违反本条例第二十条第二款规定，在核心景区内建设宾馆、招待所、度假村、疗养院、培训中心以及与风景名胜区资源保护无关的其他建筑物的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处以五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff808181971b89730197c3caee6c0aa6 := inBand 50000000 100000000
theorem rule_ff808181971b89730197c3caee6c0aa6 (fen : Nat) :
    fine_ff808181971b89730197c3caee6c0aa6 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff808181971b89730197c3caee6c0aa6 49999999, fine_ff808181971b89730197c3caee6c0aa6 50000000, fine_ff808181971b89730197c3caee6c0aa6 100000000, fine_ff808181971b89730197c3caee6c0aa6 100000001) =
    (false, true, true, false) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第六十六条　依法取得许可的食品生产经营者终止生产经营的，应当自终止生产经营之日起三十个工作日内申请注销食品生产经营许可。
实行备案管理的食品经营者终止食品经营的，应当自终止经营之日起三十个工作日内申请注销备案信息。
实行备案管理的食品经营者主体资格依法终止的，由备案机关注销备案信息，并向社会公布。
期限余量 · 「自终止生产经营之日起三十个工作日内」
-/
def left_ff8081818f19d612018f55cd5fe57cb8 := remaining .workday 30
theorem rule_ff8081818f19d612018f55cd5fe57cb8 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f55cd5fe57cb8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081818f19d612018f55cd5fe57cb8 .workday 29, left_ff8081818f19d612018f55cd5fe57cb8 .workday 30, left_ff8081818f19d612018f55cd5fe57cb8 .workday 31, left_ff8081818f19d612018f55cd5fe57cb8 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第四十五条　食品摊贩违反本条例第二十七条第一项至第五项规定的，由市场监督管理部门责令改正；拒不改正的，处以五十元以上五百元以下罚款；情节严重的，责令停业。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff808181927f0e7b01967b7dcc354893 := inBand 5000 50000
theorem rule_ff808181927f0e7b01967b7dcc354893 (fen : Nat) :
    fine_ff808181927f0e7b01967b7dcc354893 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff808181927f0e7b01967b7dcc354893 4999, fine_ff808181927f0e7b01967b7dcc354893 5000, fine_ff808181927f0e7b01967b7dcc354893 50000, fine_ff808181927f0e7b01967b7dcc354893 50001) =
    (false, true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第六十二条　违反本条例第三十七条第一款规定，在高速公路上上下人员或者装卸货物的，由高速交警机构对驾驶人处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80818199e72d6e019a520a40511bf3 := inBand 50000 200000
theorem rule_ff80818199e72d6e019a520a40511bf3 (fen : Nat) :
    fine_ff80818199e72d6e019a520a40511bf3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818199e72d6e019a520a40511bf3 49999, fine_ff80818199e72d6e019a520a40511bf3 50000, fine_ff80818199e72d6e019a520a40511bf3 200000, fine_ff80818199e72d6e019a520a40511bf3 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
