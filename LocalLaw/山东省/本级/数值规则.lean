import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文
第三十一条　违反本条例规定，明知或者应知是假冒专利，仍为其提供资金、场所、生产设备以及运输工具、销售等便利条件的，由县级以上人民政府负责专利执法的部门责令改正，没收违法所得，可以处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818199e72aa4019a0fe289282922 := inBand 1000000 5000000
theorem rule_ff80818199e72aa4019a0fe289282922 (fen : Nat) :
    fine_ff80818199e72aa4019a0fe289282922 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72aa4019a0fe289282922 999999, fine_ff80818199e72aa4019a0fe289282922 1000000, fine_ff80818199e72aa4019a0fe289282922 5000000, fine_ff80818199e72aa4019a0fe289282922 5000001) =
    (false, true, true, false) := by decide

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文
第十八条　人力资源服务机构变更名称、住所、负责人等事项的，应当自变更之日起三十日内向作出行政许可决定的人力资源社会保障部门备案；人力资源社会保障部门应当及时向社会公布变更事项。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc61277793016127c8d43609ab := remaining .day 30
theorem rule_4028abcc61277793016127c8d43609ab (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c8d43609ab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c8d43609ab .day 29, left_4028abcc61277793016127c8d43609ab .day 30, left_4028abcc61277793016127c8d43609ab .day 31, left_4028abcc61277793016127c8d43609ab .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文
第三十条　人工影响天气作业单位不得有下列行为：
（一）将人工影响天气作业设备转让给非人工影响天气作业单位或者个人；
（二）将人工影响天气作业设备用于与人工影响天气无关的活动；
（三）使用年检不合格、超过有效期或者报废的人工影响天气作业设备。
人工影响天气作业单位之间需要转让人工影响天气作业设备的，应当自转让之日起三十日内，向省气象主管机构备案。
期限余量 · 「自转让之日起三十日内」
-/
def left_ff80818182b59eac0182c43b98761450 := remaining .day 30
theorem rule_ff80818182b59eac0182c43b98761450 (used : Nat) :
    (∃ r : Int, left_ff80818182b59eac0182c43b98761450 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818182b59eac0182c43b98761450 .day 29, left_ff80818182b59eac0182c43b98761450 .day 30, left_ff80818182b59eac0182c43b98761450 .day 31, left_ff80818182b59eac0182c43b98761450 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文
第二十七条　立法听证会工作人员应当制作书面听证记录。 
陈述人可以在立法听证会结束后五日内查阅听证记录。陈述人认为听证记录有差错或者遗漏的，有权要求补正。 
听证记录由主持人、记录人签名并存档备查。
期限余量 · 「五日内」
-/
def left_ff8080816ecb2302016ed932b7ec5cbf := remaining .day 5
theorem rule_ff8080816ecb2302016ed932b7ec5cbf (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed932b7ec5cbf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816ecb2302016ed932b7ec5cbf .day 4, left_ff8080816ecb2302016ed932b7ec5cbf .day 5, left_ff8080816ecb2302016ed932b7ec5cbf .day 6, left_ff8080816ecb2302016ed932b7ec5cbf .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文
第二十六条　企业工会组织应当在职工代表大会闭会后7日内，将企业召开职工代表大会的会议资料报上一级工会备案。
期限余量 · 「7日内」
-/
def left_ff8081819a7c98d2019a99c82ffc4c9a := remaining .day 7
theorem rule_ff8081819a7c98d2019a99c82ffc4c9a (used : Nat) :
    (∃ r : Int, left_ff8081819a7c98d2019a99c82ffc4c9a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819a7c98d2019a99c82ffc4c9a .day 6, left_ff8081819a7c98d2019a99c82ffc4c9a .day 7, left_ff8081819a7c98d2019a99c82ffc4c9a .day 8, left_ff8081819a7c98d2019a99c82ffc4c9a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文
第三十条　未经供热主管部门批准，供热企业不得擅自停业。确需停业的，应当在当年采暖供热期开始六个月前向供热主管部门提出申请，供热主管部门应当自收到申请之日起二十日内作出是否批准的决定。
经批准停业的供热企业应当对供热范围内相关用户、设施管理以及热费等事宜作出妥善安排，在当年采暖供热期开始三个月前与承接的供热企业完成交接，并向供热主管部门提出书面报告。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808181927f0e7b01964807485316b1 := remaining .day 20
theorem rule_ff808181927f0e7b01964807485316b1 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01964807485316b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b01964807485316b1 .day 19, left_ff808181927f0e7b01964807485316b1 .day 20, left_ff808181927f0e7b01964807485316b1 .day 21, left_ff808181927f0e7b01964807485316b1 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文
第四十条　以唆使窃取、利诱胁迫等手段侵占他人科技成果的，由县级以上人民政府科学技术行政部门责令停止违法行为，可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612828e4d86bb4 := inBand 2000000 10000000
theorem rule_4028abcc6127779301612828e4d86bb4 (fen : Nat) :
    fine_4028abcc6127779301612828e4d86bb4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612828e4d86bb4 1999999, fine_4028abcc6127779301612828e4d86bb4 2000000, fine_4028abcc6127779301612828e4d86bb4 10000000, fine_4028abcc6127779301612828e4d86bb4 10000001) =
    (false, true, true, false) := by decide

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文
第四十条　违反本条例规定，未取得电子认证服务许可证从事电子认证服务活动的，由省人民政府信息化主管部门根据国家有关规定处理。有违法所得的，没收违法所得；违法所得三十万元以上的，处以违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得不足三十万元的，处以十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebbdfe2e42d15 := inBand 10000000 30000000
theorem rule_ff8080816eb1afb8016ebbdfe2e42d15 (fen : Nat) :
    fine_ff8080816eb1afb8016ebbdfe2e42d15 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbdfe2e42d15 9999999, fine_ff8080816eb1afb8016ebbdfe2e42d15 10000000, fine_ff8080816eb1afb8016ebbdfe2e42d15 30000000, fine_ff8080816eb1afb8016ebbdfe2e42d15 30000001) =
    (false, true, true, false) := by decide

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文
第四十条　公共体育设施管理单位应当自公共体育设施竣工验收合格之日起三十日内，将该设施的名称、地址、服务项目、收费标准等内容报所在地县（市、区）人民政府体育主管部门备案。
期限余量 · 「自公共体育设施竣工验收合格之日起三十日内」
-/
def left_4028abcc6127779301612828e7946bb8 := remaining .day 30
theorem rule_4028abcc6127779301612828e7946bb8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612828e7946bb8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612828e7946bb8 .day 29, left_4028abcc6127779301612828e7946bb8 .day 30, left_4028abcc6127779301612828e7946bb8 .day 31, left_4028abcc6127779301612828e7946bb8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文
第四十条　违反本条例规定，非法制造、贩卖、持有、使用警务辅助人员工作证件、制式服装和标识的，由公安机关予以没收，并处一千元以上五千元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818182b5a31a0182c345700a101d := inBand 100000 500000
theorem rule_ff80818182b5a31a0182c345700a101d (fen : Nat) :
    fine_ff80818182b5a31a0182c345700a101d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818182b5a31a0182c345700a101d 99999, fine_ff80818182b5a31a0182c345700a101d 100000, fine_ff80818182b5a31a0182c345700a101d 500000, fine_ff80818182b5a31a0182c345700a101d 500001) =
    (false, true, true, false) := by decide

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文
第二十三条　新建、改建公路的建筑控制区范围，应当自公路初步设计批准之日起三十日内，由公路沿线县级以上人民政府划定并公告。
公路建筑控制区与铁路线路安全保护区、航道保护范围、河道管理范围或者水工程管理和保护范围重叠的，经交通运输主管部门和铁路管理机构、水行政主管部门或者流域管理机构协商后划定。
交通运输主管部门应当在已划定范围的公路两侧建筑控制区外缘设置标桩、界桩。任何单位和个人不得损坏、擅自挪动标桩、界桩。
期限余量 · 「自公路初步设计批准之日起三十日内」
-/
def left_ff808081736bb19d01742481ddd97382 := remaining .day 30
theorem rule_ff808081736bb19d01742481ddd97382 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01742481ddd97382 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d01742481ddd97382 .day 29, left_ff808081736bb19d01742481ddd97382 .day 30, left_ff808081736bb19d01742481ddd97382 .day 31, left_ff808081736bb19d01742481ddd97382 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文
第六十九条　违反本条例规定，从事居家社区养老服务的组织未按照规定的标准提供服务的，由县级以上人民政府民政部门责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款；情节严重的，处三千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff808081713927d1017186e069ba60dd := inBand 100000 300000
theorem rule_ff808081713927d1017186e069ba60dd (fen : Nat) :
    fine_ff808081713927d1017186e069ba60dd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808081713927d1017186e069ba60dd 99999, fine_ff808081713927d1017186e069ba60dd 100000, fine_ff808081713927d1017186e069ba60dd 300000, fine_ff808081713927d1017186e069ba60dd 300001) =
    (false, true, true, false) := by decide

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文
第十九条　申请农业机械注册登记，应当提交以下证明、凭证：
（一）农业机械所有人的身份证明；
（二）农业机械销售发票或者其他能够证明其合法来历的证明；
（三）农业机械整机出厂合格证明或者进口农业机械进口凭证；
（四）法律、法规规定应当在农业机械登记时提交的其他证明、凭证。
农业机械化主管部门应当自受理申请之日起二个工作日内完成登记审查工作，对符合前款规定条件的，应当发放农业机械登记证书、号牌和行驶证；对不符合前款规定条件的，应当向申请人说明不予登记的理由。
对已领取号牌、行驶证的农业机械，应当按照国家有关规定定期进行安全技术检验。
期限余量 · 「自受理申请之日起二个工作日内」
-/
def left_ff808081736ba742017423e232ce6fac := remaining .workday 2
theorem rule_ff808081736ba742017423e232ce6fac (used : Nat) :
    (∃ r : Int, left_ff808081736ba742017423e232ce6fac .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808081736ba742017423e232ce6fac .workday 1, left_ff808081736ba742017423e232ce6fac .workday 2, left_ff808081736ba742017423e232ce6fac .workday 3, left_ff808081736ba742017423e232ce6fac .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文
第七十条　违反本条例规定，人工养殖的貂、狐、貉等非食用畜禽胴体未进行无害化处理的，由县级以上人民政府畜牧兽医部门责令改正；拒不改正的，处三千元以上三万元以下的罚款；情节严重的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff808181927f09310192bc4e0f6b49b6 := inBand 3000000 10000000
theorem rule_ff808181927f09310192bc4e0f6b49b6 (fen : Nat) :
    fine_ff808181927f09310192bc4e0f6b49b6 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181927f09310192bc4e0f6b49b6 2999999, fine_ff808181927f09310192bc4e0f6b49b6 3000000, fine_ff808181927f09310192bc4e0f6b49b6 10000000, fine_ff808181927f09310192bc4e0f6b49b6 10000001) =
    (false, true, true, false) := by decide

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文
第四十四条　违反本条例规定，供水单位擅自歇业、停业或者改变工程用途的，由县级人民政府水行政主管部门责令限期改正，并采取补救措施；逾期不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818b6b5560018b6f8533291237 := inBand 1000000 5000000
theorem rule_ff8081818b6b5560018b6f8533291237 (fen : Nat) :
    fine_ff8081818b6b5560018b6f8533291237 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b6b5560018b6f8533291237 999999, fine_ff8081818b6b5560018b6f8533291237 1000000, fine_ff8081818b6b5560018b6f8533291237 5000000, fine_ff8081818b6b5560018b6f8533291237 5000001) =
    (false, true, true, false) := by decide

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文
第五十五条　违反本条例规定，在村道的公路用地外缘起向外五十米、大中型桥梁和渡口周围二百米、隧道上方和洞口外一百米范围内从事采石、爆破等危及村道安全活动的，由县级人民政府交通运输主管部门责令停止违法行为，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54ab801a01ed184803c88 := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a01ed184803c88 (fen : Nat) :
    fine_ff8081819ff54ab801a01ed184803c88 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a01ed184803c88 499999, fine_ff8081819ff54ab801a01ed184803c88 500000, fine_ff8081819ff54ab801a01ed184803c88 3000000, fine_ff8081819ff54ab801a01ed184803c88 3000001) =
    (false, true, true, false) := by decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文
第十五条　经营管理部门审定审计报告，对审计事项作出评价，出具审计意见书；对违反国家规定的财务收支行为，需要依法给予处理，处罚的，在法定职权范围内作出审计决定或者向有关主管机关提出处理、处罚建议。
经营管理部门应当自收到审计报告之日起三十日内，将审计意见书或者审计决定送达被审计单位和有关单位。
审计决定自送达之日起生效。
期限余量 · 「自收到审计报告之日起三十日内」
-/
def left_4028abcc61277793016127c9d3b30a9e := remaining .day 30
theorem rule_4028abcc61277793016127c9d3b30a9e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c9d3b30a9e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c9d3b30a9e .day 29, left_4028abcc61277793016127c9d3b30a9e .day 30, left_4028abcc61277793016127c9d3b30a9e .day 31, left_4028abcc61277793016127c9d3b30a9e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文
第九条　农村集体经济组织取得、变更或者终止集体资产所有权，其集体资产数额较大的，须经其集体经济组织成员大会或者成员代表大会讨论同意，并在集体资产所有权取得、变更或者终止之日起三十日内，向乡（镇）人民政府备案。法律、法规另有规定的，从其规定。
前款规定集体资产数额较大的具体数额，由县级人民政府确定。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612814e55a5588 := remaining .day 30
theorem rule_4028abcc6127779301612814e55a5588 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612814e55a5588 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612814e55a5588 .day 29, left_4028abcc6127779301612814e55a5588 .day 30, left_4028abcc6127779301612814e55a5588 .day 31, left_4028abcc6127779301612814e55a5588 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文
第十六条　市场监督管理部门应当自农民专业合作社设立、变更或者注销登记之日起二十日内，将农民专业合作社的有关信息抄送同级农业农村主管部门。
期限余量 · 「自农民专业合作社设立、变更或者注销登记之日起二十日内」
-/
def left_ff808081736bb19d017423de7d0772e2 := remaining .day 20
theorem rule_ff808081736bb19d017423de7d0772e2 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017423de7d0772e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081736bb19d017423de7d0772e2 .day 19, left_ff808081736bb19d017423de7d0772e2 .day 20, left_ff808081736bb19d017423de7d0772e2 .day 21, left_ff808081736bb19d017423de7d0772e2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文
第十七条　违反本规定第十三条第（三）、（四）项的，分别由市文物、工商行政管理、公安等部门依法予以取缔，没收违法所得及商品，并处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612825f65f6868 := inBand 200000 1000000
theorem rule_4028abcc6127779301612825f65f6868 (fen : Nat) :
    fine_4028abcc6127779301612825f65f6868 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612825f65f6868 199999, fine_4028abcc6127779301612825f65f6868 200000, fine_4028abcc6127779301612825f65f6868 1000000, fine_4028abcc6127779301612825f65f6868 1000001) =
    (false, true, true, false) := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文
第六十一条　违反本条例规定，屠宰厂（场）、动物饲养场、动物隔离场等场所未按照规定配备与其生产规模相适应的无害化处理设施设备，并且未委托无害化处理运营单位集中处理本厂（场）病死动物和病害动物产品的，由县级以上人民政府动物防疫主管部门责令改正，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081817e008c43017e28e9ab045ec9 := inBand 2000000 5000000
theorem rule_ff8081817e008c43017e28e9ab045ec9 (fen : Nat) :
    fine_ff8081817e008c43017e28e9ab045ec9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817e008c43017e28e9ab045ec9 1999999, fine_ff8081817e008c43017e28e9ab045ec9 2000000, fine_ff8081817e008c43017e28e9ab045ec9 5000000, fine_ff8081817e008c43017e28e9ab045ec9 5000001) =
    (false, true, true, false) := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文
第十四条　双方当事人可以自调解协议书生效之日起十五日内，共同向有管辖权的劳动人事争议仲裁委员会提出仲裁审查申请。劳动人事争议仲裁委员会经审查认为调解协议书形式和内容合法有效的，应当依法出具仲裁调解书。
期限余量 · 「自调解协议书生效之日起十五日内」
-/
def left_4028abcc6127779301612827c8936a8d := remaining .day 15
theorem rule_4028abcc6127779301612827c8936a8d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612827c8936a8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612827c8936a8d .day 14, left_4028abcc6127779301612827c8936a8d .day 15, left_4028abcc6127779301612827c8936a8d .day 16, left_4028abcc6127779301612827c8936a8d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文
第五十二条　用工单位应当自劳务派遣协议订立之日起三十日内，将劳务派遣协议文本以及使用被派遣劳动者岗位情况报县级以上人民政府劳动行政部门备案。
期限余量 · 「自劳务派遣协议订立之日起三十日内」
-/
def left_4028abcc612777930161288a039940ca := remaining .day 30
theorem rule_4028abcc612777930161288a039940ca (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288a039940ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288a039940ca .day 29, left_4028abcc612777930161288a039940ca .day 30, left_4028abcc612777930161288a039940ca .day 31, left_4028abcc612777930161288a039940ca .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文
第十八条　人力资源社会保障行政部门对劳动和社会保障违法行为的调查，应当自立案之日起六十个工作日内完成；对情况复杂的，经人力资源社会保障行政部门负责人批准，可以延长三十个工作日。
期限余量 · 「自立案之日起六十个工作日内」
-/
def left_ff80808175265dd40176b835f2ba3cd8 := remaining .workday 60
theorem rule_ff80808175265dd40176b835f2ba3cd8 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176b835f2ba3cd8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff80808175265dd40176b835f2ba3cd8 .workday 59, left_ff80808175265dd40176b835f2ba3cd8 .workday 60, left_ff80808175265dd40176b835f2ba3cd8 .workday 61, left_ff80808175265dd40176b835f2ba3cd8 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文
第二十条　因南水北调工程抢修、抢险等紧急情况需要使用相邻土地或者设施的，南水北调工程运行单位可以先行使用，但是应当及时告知该土地或者设施的所有权人、使用权人，并于事后恢复原状；需要采伐林木的，可以先行采伐，但是应当自紧急情况结束之日起三十日内报告林业部门，依法补办相关手续。造成损失的，应当依法予以补偿。
期限余量 · 「自紧急情况结束之日起三十日内」
-/
def left_4028abcc61277793016127d93685181b := remaining .day 30
theorem rule_4028abcc61277793016127d93685181b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d93685181b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d93685181b .day 29, left_4028abcc61277793016127d93685181b .day 30, left_4028abcc61277793016127d93685181b .day 31, left_4028abcc61277793016127d93685181b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文
第二十条　违反本条例规定，严重妨碍厂务公开的行为，有关部门不予处理或者处理不当的，县（市、区）以上厂务公开民主管理领导机构应当向其发出督促处理建议书，有关部门自接到督促处理建议书之日起三十日内依法处理并作出答复；逾期不处理又不答复的，县（市、区）以上厂务公开民主管理领导机构应当建议有关部门责令其限期改正。拒不改正的，由有关部门对直接负责的主管人员和其他直接责任人员给予处分。
期限余量 · 「自接到督促处理建议书之日起三十日内」
-/
def left_4028abcc61277793016127c7dde308b9 := remaining .day 30
theorem rule_4028abcc61277793016127c7dde308b9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c7dde308b9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c7dde308b9 .day 29, left_4028abcc61277793016127c7dde308b9 .day 30, left_4028abcc61277793016127c7dde308b9 .day 31, left_4028abcc61277793016127c7dde308b9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文
第二十五条　历史文化名城和中国历史文化名镇、名村保护规划由省人民政府审批。
省历史文化名镇、名村、历史文化街区和传统风貌区保护规划由城市、县人民政府审批，报省住房城乡建设主管部门、省自然资源主管部门和省文物主管部门备案。
保护规划组织编制机关应当自规划批准之日起三十日内，向社会公布保护规划主要内容，为公众查阅提供方便。
期限余量 · 「自规划批准之日起三十日内」
-/
def left_ff8081818def4e1c018df901bec92da9 := remaining .day 30
theorem rule_ff8081818def4e1c018df901bec92da9 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018df901bec92da9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def4e1c018df901bec92da9 .day 29, left_ff8081818def4e1c018df901bec92da9 .day 30, left_ff8081818def4e1c018df901bec92da9 .day 31, left_ff8081818def4e1c018df901bec92da9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文
第二十八条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉，选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff80808177e75f8801788b60828c3f45 := remaining .day 3
theorem rule_ff80808177e75f8801788b60828c3f45 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801788b60828c3f45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808177e75f8801788b60828c3f45 .day 2, left_ff80808177e75f8801788b60828c3f45 .day 3, left_ff80808177e75f8801788b60828c3f45 .day 4, left_ff80808177e75f8801788b60828c3f45 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文
第四十一条　申请人对人民法院驳回申请不服或者被申请人对人身安全保护令不服的，可以自裁定生效之日起五日内向作出裁定的人民法院申请复议一次。人民法院依法作出人身安全保护令的，复议期间不停止人身安全保护令的执行。
期限余量 · 「自裁定生效之日起五日内」
-/
def left_2c90e5b9681cdbbd016854b8eccd0d2b := remaining .day 5
theorem rule_2c90e5b9681cdbbd016854b8eccd0d2b (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd016854b8eccd0d2b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5b9681cdbbd016854b8eccd0d2b .day 4, left_2c90e5b9681cdbbd016854b8eccd0d2b .day 5, left_2c90e5b9681cdbbd016854b8eccd0d2b .day 6, left_2c90e5b9681cdbbd016854b8eccd0d2b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文
第十七条　禁止制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息，诱导食品浪费。
网络音视频服务提供者发现用户有前款禁止行为的，应当立即停止传输相关信息；情节严重的，应当停止提供信息服务。
广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由广播电视、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处三万元以上十万元以下的罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff80818182b5a6d30182c348da06118b := inBand 3000000 10000000
theorem rule_ff80818182b5a6d30182c348da06118b (fen : Nat) :
    fine_ff80818182b5a6d30182c348da06118b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80818182b5a6d30182c348da06118b 2999999, fine_ff80818182b5a6d30182c348da06118b 3000000, fine_ff80818182b5a6d30182c348da06118b 10000000, fine_ff80818182b5a6d30182c348da06118b 10000001) =
    (false, true, true, false) := by decide

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文
第三十二条　违反本条例规定，有下列行为之一的，由台儿庄古城保护管理机构处五十元以上三百元以下罚款：
（一）在水体内洗涤物品，污染水质的；
（二）放养家禽、家畜的；
（三）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖残渣的。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def fine_4028abcc61277793016127c3f06604da := inBand 5000 30000
theorem rule_4028abcc61277793016127c3f06604da (fen : Nat) :
    fine_4028abcc61277793016127c3f06604da fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (fine_4028abcc61277793016127c3f06604da 4999, fine_4028abcc61277793016127c3f06604da 5000, fine_4028abcc61277793016127c3f06604da 30000, fine_4028abcc61277793016127c3f06604da 30001) =
    (false, true, true, false) := by decide

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文
第三十条　县级以上人民政府台湾事务办事机构接到台湾同胞投资者投诉，应当自接到投诉之日起十五日内将处理意见回复投诉人；对不属于本机构职责的，应当自接到投诉之日起五日内移交有权处理的部门办理，并将移交情况及时告知投诉人。
投诉事项重大、复杂的，台湾事务办事机构可以提请本级人民政府或者上级台湾事务办事机构处理。
期限余量 · 「自接到投诉之日起五日内」
-/
def left_2c90e5bb681ce128016854dccda00d9f := remaining .day 5
theorem rule_2c90e5bb681ce128016854dccda00d9f (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016854dccda00d9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5bb681ce128016854dccda00d9f .day 4, left_2c90e5bb681ce128016854dccda00d9f .day 5, left_2c90e5bb681ce128016854dccda00d9f .day 6, left_2c90e5bb681ce128016854dccda00d9f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文
第四十七条　司法鉴定利害关系人认为司法鉴定机构、司法鉴定人在执业活动中有违法违规行为，可以向有管辖权的县级以上人民政府司法行政部门书面投诉。
司法行政部门应当自收到投诉材料之日起七个工作日内，作出是否受理的决定，并书面告知投诉人。投诉材料不齐全的，应当及时告知投诉人补充，所需时间不计算在规定期限内。
司法行政部门对投诉受理的，应当依照有关规定进行调查处理，并将查处结果书面告知投诉人；不受理的应当告知理由。
司法行政部门对涉及专业技术或者违反行业规范的投诉事项，可以交由司法鉴定协会调查处理。
期限余量 · 「自收到投诉材料之日起七个工作日内」
-/
def left_4028abcc61277793016127c9f13c0ab3 := remaining .workday 7
theorem rule_4028abcc61277793016127c9f13c0ab3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c9f13c0ab3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127c9f13c0ab3 .workday 6, left_4028abcc61277793016127c9f13c0ab3 .workday 7, left_4028abcc61277793016127c9f13c0ab3 .workday 8, left_4028abcc61277793016127c9f13c0ab3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文
第三十二条　制定机关自行修改或者废止规范性文件、按照书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人民代表大会常务委员会书面报告。
期限余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def left_ff808181927f12760193f775e0215e96 := remaining .day 30
theorem rule_ff808181927f12760193f775e0215e96 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193f775e0215e96 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760193f775e0215e96 .day 29, left_ff808181927f12760193f775e0215e96 .day 30, left_ff808181927f12760193f775e0215e96 .day 31, left_ff808181927f12760193f775e0215e96 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文
第十一条　商品房预售，房地产开发企业应当与买受人订立商品房预售合同。房地产开发企业应当自合同订立之日起三十日内，依法办理商品房预售合同备案手续，并于十五日内书面告知买受人。
备案机关应当应用网络信息技术，实行商品房预售合同网上备案。
期限余量 · 「自合同订立之日起三十日内」
-/
def left_ff8081817e008c43017e0e3cc9682fd0 := remaining .day 30
theorem rule_ff8081817e008c43017e0e3cc9682fd0 (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e0e3cc9682fd0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008c43017e0e3cc9682fd0 .day 29, left_ff8081817e008c43017e0e3cc9682fd0 .day 30, left_ff8081817e008c43017e0e3cc9682fd0 .day 31, left_ff8081817e008c43017e0e3cc9682fd0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文
第三十四条　产生危险废物的单位应当按照国家有关规定制定危险废物管理计划，并在每年1月31日前报所在地人民政府生态环境主管部门备案。
产生危险废物的单位有下列情形之一的，应当对危险废物管理计划进行调整，并自发生改变之日起十个工作日内向所在地人民政府生态环境主管部门重新备案：
（一）产生的危险废物种类发生变化的；
（二）危险废物产生数量超过预计数量的百分之二十的；
（三）危险废物产生数量少于预计数量的百分之五十的；
（四）危险废物自行利用、处置设备、工艺发生变化的；
（五）委托他人收集、贮存、利用或者处置危险废物，受托方发生变更的；
（六）发生其他重大改变事项的。
期限余量 · 「自发生改变之日起十个工作日内」
-/
def left_ff8081819ff54a6401a01eb9ebc757a3 := remaining .workday 10
theorem rule_ff8081819ff54a6401a01eb9ebc757a3 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a01eb9ebc757a3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54a6401a01eb9ebc757a3 .workday 9, left_ff8081819ff54a6401a01eb9ebc757a3 .workday 10, left_ff8081819ff54a6401a01eb9ebc757a3 .workday 11, left_ff8081819ff54a6401a01eb9ebc757a3 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文
第二十七条　本条例施行前正在建设或者已经建成投入使用的涉及国家安全事项的建设项目，建设单位或者所有人、使用人应当自接到国家安全机关通知之日起三十日内，向国家安全机关备案。
期限余量 · 「自接到国家安全机关通知之日起三十日内」
-/
def left_4028abcc61277793016127cdd2b20dd8 := remaining .day 30
theorem rule_4028abcc61277793016127cdd2b20dd8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cdd2b20dd8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127cdd2b20dd8 .day 29, left_4028abcc61277793016127cdd2b20dd8 .day 30, left_4028abcc61277793016127cdd2b20dd8 .day 31, left_4028abcc61277793016127cdd2b20dd8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文
第十六条　房屋征收事项符合法定条件的，由市、县级人民政府依法作出房屋征收决定。
市、县级人民政府应当自作出房屋征收决定之日起三日内在房屋征收范围内发布公告。公告应当载明征收补偿方案和行政复议、行政诉讼权利等事项。
房屋被依法征收的，国有土地使用权同时收回。
期限余量 · 「自作出房屋征收决定之日起三日内」
-/
def left_ff808081736bb19d01742493219073bd := remaining .day 3
theorem rule_ff808081736bb19d01742493219073bd (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01742493219073bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081736bb19d01742493219073bd .day 2, left_ff808081736bb19d01742493219073bd .day 3, left_ff808081736bb19d01742493219073bd .day 4, left_ff808081736bb19d01742493219073bd .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文
第三十二条　违反本条例第二十八条规定，擅自进入国有林场进行养蜂、狩猎、采集、放牧等活动的，由林业行政主管部门处以一百元以上一千元以下罚款；造成森林资源毁坏的，由林业行政主管部门责令其赔偿损失，并限期补栽毁坏株数１至３倍的树木。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_2c90e5ba6200715a0163ecac47ca6da1 := inBand 10000 100000
theorem rule_2c90e5ba6200715a0163ecac47ca6da1 (fen : Nat) :
    fine_2c90e5ba6200715a0163ecac47ca6da1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_2c90e5ba6200715a0163ecac47ca6da1 9999, fine_2c90e5ba6200715a0163ecac47ca6da1 10000, fine_2c90e5ba6200715a0163ecac47ca6da1 100000, fine_2c90e5ba6200715a0163ecac47ca6da1 100001) =
    (false, true, true, false) := by decide

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文
第四十六条　违反本条例规定，土地整治从业单位违反有关技术标准、规程进行设计、施工、监理等业务，或者弄虚作假谋取不正当利益的，由有关部门依照法律、法规进行处罚；法律、法规未规定法律责任的，由县级以上人民政府国土资源主管部门处五万元以上十万元以下罚款；情节严重，造成重大损失的，列入不良信用名单，三年内不得参与土地整治项目；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127d98b501873 := inBand 5000000 10000000
theorem rule_4028abcc61277793016127d98b501873 (fen : Nat) :
    fine_4028abcc61277793016127d98b501873 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d98b501873 4999999, fine_4028abcc61277793016127d98b501873 5000000, fine_4028abcc61277793016127d98b501873 10000000, fine_4028abcc61277793016127d98b501873 10000001) =
    (false, true, true, false) := by decide

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文
第七十四条　违反本条例规定，在土壤污染严重的区域和其他需要重点保护的区域内使用剧毒、高毒、高残留农药的，由县级以上人民政府农业农村部门责令改正，对单位处五万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a01ed8dc6f410e := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a01ed8dc6f410e (fen : Nat) :
    fine_ff8081819ff541ea01a01ed8dc6f410e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a01ed8dc6f410e 199999, fine_ff8081819ff541ea01a01ed8dc6f410e 200000, fine_ff8081819ff541ea01a01ed8dc6f410e 1000000, fine_ff8081819ff541ea01a01ed8dc6f410e 1000001) =
    (false, true, true, false) := by decide

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文
第十七条　编纂单位应当在地方史志出版后三十日内向当地和上级人民政府史志工作机构报送样书和电子文本。以县级以上行政区划冠名的地方志、地方综合年鉴、综合地情文献在编纂过程中形成的档案资料，应当移交同级国家综合档案馆保管。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127dc10fa1adc := remaining .day 30
theorem rule_4028abcc61277793016127dc10fa1adc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc10fa1adc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127dc10fa1adc .day 29, left_4028abcc61277793016127dc10fa1adc .day 30, left_4028abcc61277793016127dc10fa1adc .day 31, left_4028abcc61277793016127dc10fa1adc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文
第八十八条　负责地方性法规实施的单位，应当自制定、修改的地方性法规实施满一年之日起三十日内，向省人民代表大会常务委员会书面报告地方性法规实施情况。
期限余量 · 「自制定、修改的地方性法规实施满一年之日起三十日内」
-/
def left_ff80818189b5beeb0189f739191227b7 := remaining .day 30
theorem rule_ff80818189b5beeb0189f739191227b7 (used : Nat) :
    (∃ r : Int, left_ff80818189b5beeb0189f739191227b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818189b5beeb0189f739191227b7 .day 29, left_ff80818189b5beeb0189f739191227b7 .day 30, left_ff80818189b5beeb0189f739191227b7 .day 31, left_ff80818189b5beeb0189f739191227b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文
第五十三条　违反本条例规定，地方金融组织不按照要求进行整改的，由县级以上人民政府地方金融监管机构责令改正，处三万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127c950a60a2f := inBand 3000000 5000000
theorem rule_4028abcc61277793016127c950a60a2f (fen : Nat) :
    fine_4028abcc61277793016127c950a60a2f fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127c950a60a2f 2999999, fine_4028abcc61277793016127c950a60a2f 3000000, fine_4028abcc61277793016127c950a60a2f 5000000, fine_4028abcc61277793016127c950a60a2f 5000001) =
    (false, true, true, false) := by decide

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文
第二十四条　违反本条例第十五条第(七)项规定的，由县级以上人民政府地震行政主管部门责令停止违法行为；对地震监测设施与地震观测环境未造成影响的，责令限期补办相关手续；对地震监测设施与地震观测环境造成影响的，责令限期拆除，逾期未拆除的，由县级以上人民政府地震行政主管部门申请人民法院强制拆除；情节严重的，可以处五千元以上十万元以下的罚款；造成损失的，依法承担民事责任。
罚款区间 · 「五千元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127cc73b10cc5 := inBand 500000 10000000
theorem rule_4028abcc61277793016127cc73b10cc5 (fen : Nat) :
    fine_4028abcc61277793016127cc73b10cc5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127cc73b10cc5 499999, fine_4028abcc61277793016127cc73b10cc5 500000, fine_4028abcc61277793016127cc73b10cc5 10000000, fine_4028abcc61277793016127cc73b10cc5 10000001) =
    (false, true, true, false) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文
第七十五条　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，城乡规划主管部门应当向本级人民政府报告。本级人民政府应当自收到报告之日起七日内书面责成有关部门采取查封施工现场、强制拆除等措施，并依法作出处理。
期限余量 · 「自收到报告之日起七日内」
-/
def left_ff8080816eb1afb8016ebbc1f59924d2 := remaining .day 7
theorem rule_ff8080816eb1afb8016ebbc1f59924d2 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbc1f59924d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816eb1afb8016ebbc1f59924d2 .day 6, left_ff8080816eb1afb8016ebbc1f59924d2 .day 7, left_ff8080816eb1afb8016ebbc1f59924d2 .day 8, left_ff8080816eb1afb8016ebbc1f59924d2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文
第四十条　违反本条例规定，擅自占用或者毁坏市政公用设施、环卫设施、园林绿地等的，由城市建设主管部门责令其限期退还，恢复原状，并处以一万元以上十万元以下罚款。造成损失的，应当依法承担赔偿责任。构成犯罪的，依法追究刑事责任；尚不构成犯罪，应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a01eb717715792 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a01eb717715792 (fen : Nat) :
    fine_ff8081819ff54a6401a01eb717715792 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a01eb717715792 999999, fine_ff8081819ff54a6401a01eb717715792 1000000, fine_ff8081819ff54a6401a01eb717715792 10000000, fine_ff8081819ff54a6401a01eb717715792 10000001) =
    (false, true, true, false) := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文
第四十九条　违反本条例规定，在需要特殊保护的区域及其周边从事产生恶臭气体的生产经营活动的，由生态环境主管部门或者其他负有监督管理职责的部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停产整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a01eb8cf32579c := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a01eb8cf32579c (fen : Nat) :
    fine_ff8081819ff54a6401a01eb8cf32579c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a01eb8cf32579c 999999, fine_ff8081819ff54a6401a01eb8cf32579c 1000000, fine_ff8081819ff54a6401a01eb8cf32579c 10000000, fine_ff8081819ff54a6401a01eb8cf32579c 10000001) =
    (false, true, true, false) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文
第五十八条　妇女合法权益受到侵害的，可以向妇女联合会等妇女组织求助。妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位查处。有关部门或者单位应当依法查处，并于六十日内予以答复；不予处理或者处理不当的，县级以上人民政府负责妇女儿童工作的机构机制、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。受害妇女进行诉讼需要帮助的，妇女联合会应当给予支持和帮助。
县级以上人民政府应当采取开通妇女权益保护服务热线等方式，及时受理、移送有关侵害妇女合法权益的投诉、举报；有关部门或者单位接到投诉、举报后，应当及时予以处置。
期限余量 · 「六十日内」
-/
def left_ff8081819ff54ab801a01e8ac3483aeb := remaining .day 60
theorem rule_ff8081819ff54ab801a01e8ac3483aeb (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a01e8ac3483aeb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54ab801a01e8ac3483aeb .day 59, left_ff8081819ff54ab801a01e8ac3483aeb .day 60, left_ff8081819ff54ab801a01e8ac3483aeb .day 61, left_ff8081819ff54ab801a01e8ac3483aeb .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第二十五条　设立民办幼儿园，应当向所在地县（市、区）人民政府审批机关提出申请。
审批机关应当自受理之日起二十个工作日内作出是否批准的决定。符合条件的，发给办学许可证，并向社会公告；不符合条件的，书面说明理由。
民办幼儿园取得办学许可证后，应当进行法人登记，登记机关应当依法予以办理。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_ff8081817e00906b017e0e41086a3056 := remaining .workday 20
theorem rule_ff8081817e00906b017e0e41086a3056 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0e41086a3056 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817e00906b017e0e41086a3056 .workday 19, left_ff8081817e00906b017e0e41086a3056 .workday 20, left_ff8081817e00906b017e0e41086a3056 .workday 21, left_ff8081817e00906b017e0e41086a3056 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文
第四十七条　学校发现学生有欺凌和暴力行为，应当采取措施保护、帮助受伤害者，自发现之日起十日内完成调查，并按照规定进行处置；发现涉嫌违法犯罪的，应当向公安机关报案。
期限余量 · 「自发现之日起十日内」
-/
def left_2c90e5b9681cdbbd016854d86a220d39 := remaining .day 10
theorem rule_2c90e5b9681cdbbd016854d86a220d39 (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd016854d86a220d39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b9681cdbbd016854d86a220d39 .day 9, left_2c90e5b9681cdbbd016854d86a220d39 .day 10, left_2c90e5b9681cdbbd016854d86a220d39 .day 11, left_2c90e5b9681cdbbd016854d86a220d39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十二条　生产经营单位的主要负责人违反本条例第十七条第三项、第四项、第五项规定的，责令限期改正，处二万元以上五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，责令生产经营单位停产停业整顿。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081817e008eb5017e0a1062c422de := inBand 2000000 5000000
theorem rule_ff8081817e008eb5017e0a1062c422de (fen : Nat) :
    fine_ff8081817e008eb5017e0a1062c422de fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817e008eb5017e0a1062c422de 1999999, fine_ff8081817e008eb5017e0a1062c422de 2000000, fine_ff8081817e008eb5017e0a1062c422de 5000000, fine_ff8081817e008eb5017e0a1062c422de 5000001) =
    (false, true, true, false) := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文
第五十三条　违反本条例规定，在寺观教堂外利用投影、灯光等手段营造有大型露天宗教造像效果的图像、影像的，由县级以上宗教事务部门会同有关部门责令改正，情节严重的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016cd73e8050187b := inBand 100000 1000000
theorem rule_2c90e5b96c128b4c016cd73e8050187b (fen : Nat) :
    fine_2c90e5b96c128b4c016cd73e8050187b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016cd73e8050187b 99999, fine_2c90e5b96c128b4c016cd73e8050187b 100000, fine_2c90e5b96c128b4c016cd73e8050187b 1000000, fine_2c90e5b96c128b4c016cd73e8050187b 1000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文
第十八条　被查处的违法产品生产者、销售者下落不明的，查处部门可以发布公告，责令其自公告之日起六十日内到指定地点接受处理；逾期不到的，查处部门可以将违法产品连同涉案财物予以没收，并不免除违法产品生产者或者销售者的法律责任。
期限余量 · 「自公告之日起六十日内」
-/
def left_4028abcc6127779301612886e6533e67 := remaining .day 60
theorem rule_4028abcc6127779301612886e6533e67 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612886e6533e67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612886e6533e67 .day 59, left_4028abcc6127779301612886e6533e67 .day 60, left_4028abcc6127779301612886e6533e67 .day 61, left_4028abcc6127779301612886e6533e67 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第十五条　承包方可以自主决定依法采取出租（转包）、入股以及合作经营、合伙经营等方式流转土地经营权。流转土地经营权的，当事人双方应当依法签订书面土地流转合同，并自合同签订之日起三十日内向发包方备案。
土地经营权人依照流转合同，依法享有生产经营自主权，任何组织或者个人不得干涉。
期限余量 · 「自合同签订之日起三十日内」
-/
def left_ff8081817b5e8b6b017b617d960d04d8 := remaining .day 30
theorem rule_ff8081817b5e8b6b017b617d960d04d8 (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8b6b017b617d960d04d8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b5e8b6b017b617d960d04d8 .day 29, left_ff8081817b5e8b6b017b617d960d04d8 .day 30, left_ff8081817b5e8b6b017b617d960d04d8 .day 31, left_ff8081817b5e8b6b017b617d960d04d8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第二十条　居民委员会应当自新一届居民委员会产生之日起十日内完成工作移交。工作移交由居民选举委员会主持，由街道办事处、乡镇人民政府监督。
工作移交完成后，居民选举委员会即行解散。
期限余量 · 「自新一届居民委员会产生之日起十日内」
-/
def left_ff8081819cf9f396019db937733e69ec := remaining .day 10
theorem rule_ff8081819cf9f396019db937733e69ec (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019db937733e69ec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819cf9f396019db937733e69ec .day 9, left_ff8081819cf9f396019db937733e69ec .day 10, left_ff8081819cf9f396019db937733e69ec .day 11, left_ff8081819cf9f396019db937733e69ec .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第二十六条　村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，由乡镇人民政府、街道办事处监督。原村民委员会逾期拒不移交的，新一届村民委员会可以向乡镇人民政府、街道办事处提出书面申诉，乡镇人民政府、街道办事处应当自收到申诉书之日起五日内下达移交通知书，依法责令改正。
工作移交完成后，村民选举委员会即行解散。
期限余量 · 「自收到申诉书之日起五日内」
-/
def left_ff8081819cf9f6cf019db93ceb357e2c := remaining .day 5
theorem rule_ff8081819cf9f6cf019db93ceb357e2c (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019db93ceb357e2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819cf9f6cf019db93ceb357e2c .day 4, left_ff8081819cf9f6cf019db93ceb357e2c .day 5, left_ff8081819cf9f6cf019db93ceb357e2c .day 6, left_ff8081819cf9f6cf019db93ceb357e2c .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文
第十五条　从事水产苗种生产的单位、个人必须向县级以上人民政府渔业行政主管部门提出申请，经批准后方可生产，但自育、自用的水产苗种除外。
县级以上人民政府渔业行政主管部门应当自收到申请之日起三十日内作出许可或者不予许可决定。对不予许可的，应当书面答复并说明理由。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8080816eb1afb8016ec02529b66e0a := remaining .day 30
theorem rule_ff8080816eb1afb8016ec02529b66e0a (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec02529b66e0a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec02529b66e0a .day 29, left_ff8080816eb1afb8016ec02529b66e0a .day 30, left_ff8080816eb1afb8016ec02529b66e0a .day 31, left_ff8080816eb1afb8016ec02529b66e0a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文
第三十五条　违反本办法第二十八条规定，隐瞒、谎报、延报、拒报煤矿伤亡事故的，由煤矿安全监察机构给予警告，并可处以三万元以上十五万元以下罚款；情节严重的，由煤炭管理部门责令停产整顿；对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf51c04849d6 := inBand 3000000 15000000
theorem rule_ff8080816eb1afb8016ebf51c04849d6 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf51c04849d6 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf51c04849d6 2999999, fine_ff8080816eb1afb8016ebf51c04849d6 3000000, fine_ff8080816eb1afb8016ebf51c04849d6 15000000, fine_ff8080816eb1afb8016ebf51c04849d6 15000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文
第二十六条　有下列行为之一的，由县级以上人民政府卫生行政部门予以取缔，没收违法所得，可以并处一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612889f9ea40c1 := inBand 1000000 10000000
theorem rule_4028abcc6127779301612889f9ea40c1 (fen : Nat) :
    fine_4028abcc6127779301612889f9ea40c1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612889f9ea40c1 999999, fine_4028abcc6127779301612889f9ea40c1 1000000, fine_4028abcc6127779301612889f9ea40c1 10000000, fine_4028abcc6127779301612889f9ea40c1 10000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文
第六十九条　有违反本办法第二十一条第一款、第二十四条第一款规定行为之一的，处二十元罚款。
有违反本办法第五十六条第一项至第三项规定行为之一的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80818198a7eafa0198f4cc7d57798b := inBand 2000 5000
theorem rule_ff80818198a7eafa0198f4cc7d57798b (fen : Nat) :
    fine_ff80818198a7eafa0198f4cc7d57798b fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80818198a7eafa0198f4cc7d57798b 1999, fine_ff80818198a7eafa0198f4cc7d57798b 2000, fine_ff80818198a7eafa0198f4cc7d57798b 5000, fine_ff80818198a7eafa0198f4cc7d57798b 5001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文
第二十八条　违反本办法规定，破坏野生动物的窝、巢以及其他生息繁衍场所的，由县级人民政府野生动物保护主管部门责令停止破坏行为，限期恢复原状，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818def4e1c018df9056eb72e6b := inBand 50000 500000
theorem rule_ff8081818def4e1c018df9056eb72e6b (fen : Nat) :
    fine_ff8081818def4e1c018df9056eb72e6b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818def4e1c018df9056eb72e6b 49999, fine_ff8081818def4e1c018df9056eb72e6b 50000, fine_ff8081818def4e1c018df9056eb72e6b 500000, fine_ff8081818def4e1c018df9056eb72e6b 500001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文
第四十条　违反本办法规定，未经批准在河道、湖泊管理范围内挖筑鱼塘或者在河道滩地堆放物料、开采地下资源、进行考古发掘的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上三万元以下的罚款。堆放的物料属于污染物的，依照生态环境保护相关法律、行政法规予以处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081819ff54ab801a01ed55b133c9e := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a01ed55b133c9e (fen : Nat) :
    fine_ff8081819ff54ab801a01ed55b133c9e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a01ed55b133c9e 999999, fine_ff8081819ff54ab801a01ed55b133c9e 1000000, fine_ff8081819ff54ab801a01ed55b133c9e 3000000, fine_ff8081819ff54ab801a01ed55b133c9e 3000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文
第十条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知之日起三日内」
-/
def left_4028abcc6127779301612829ea786ccc := remaining .day 3
theorem rule_4028abcc6127779301612829ea786ccc (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612829ea786ccc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612829ea786ccc .day 2, left_4028abcc6127779301612829ea786ccc .day 3, left_4028abcc6127779301612829ea786ccc .day 4, left_4028abcc6127779301612829ea786ccc .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第三十条　审计组实施审计后应当向审计机关提出审计组的审计报告。审计组的审计报告报送审计机关前，应当征求被审计对象的意见。
被审计对象应当自接到审计组的审计报告之日起十日内，将其书面意见送交审计组；逾期未提出书面意见的，视同无异议。
期限余量 · 「自接到审计组的审计报告之日起十日内」
-/
def left_ff8080816eb1afb8016ebf57059f4bee := remaining .day 10
theorem rule_ff8080816eb1afb8016ebf57059f4bee (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf57059f4bee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebf57059f4bee .day 9, left_ff8080816eb1afb8016ebf57059f4bee .day 10, left_ff8080816eb1afb8016ebf57059f4bee .day 11, left_ff8080816eb1afb8016ebf57059f4bee .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第三十九条　县级以上人民政府应当建立就业和失业登记制度，由公共就业服务机构为劳动者免费办理就业和失业登记，发放就业、失业登记证。
就业、失业登记证记载劳动者就业和失业状况。劳动者凭就业、失业登记证，享受公共就业服务和就业扶持政策。登记证样式和管理办法，由省人民政府人力资源社会保障部门统一制定。
用人单位招用劳动者的，应当自用工之日起三十日内到当地公共就业服务机构为劳动者办理就业登记手续。自谋职业、灵活就业人员可以到公共就业服务机构办理就业登记手续。
法定劳动年龄内、有劳动能力和就业需求的失业人员可以到公共就业服务机构办理失业登记。
期限余量 · 「自用工之日起三十日内」
-/
def left_4028abcc612777930161288a196040db := remaining .day 30
theorem rule_4028abcc612777930161288a196040db (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288a196040db .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288a196040db .day 29, left_4028abcc612777930161288a196040db .day 30, left_4028abcc612777930161288a196040db .day 31, left_4028abcc612777930161288a196040db .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第十五条　工会应当建立健全劳动法律监督投诉举报制度。
任何单位和个人对违反劳动法律、法规的行为，有权向工会劳动法律监督委员会投诉举报。工会劳动法律监督委员会对投诉人、举报人信息应当予以保密。
工会劳动法律监督委员会接到对用人单位违反劳动法律、法规的投诉举报，应当进行登记。经审查，投诉举报事项属于工会劳动法律监督范围的，应当开展调查，并自接到投诉举报之日起三十个工作日内完成调查；对不属于工会劳动法律监督范围或者已经由行政机关、仲裁机构、人民法院受理的投诉举报事项，不予受理，并自接到投诉举报之日起五个工作日内告知实名投诉人、举报人。
期限余量 · 「自接到投诉举报之日起三十个工作日内」
-/
def left_ff8081817b5e8945017b6178817c03f9 := remaining .workday 30
theorem rule_ff8081817b5e8945017b6178817c03f9 (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8945017b6178817c03f9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817b5e8945017b6178817c03f9 .workday 29, left_ff8081817b5e8945017b6178817c03f9 .workday 30, left_ff8081817b5e8945017b6178817c03f9 .workday 31, left_ff8081817b5e8945017b6178817c03f9 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第五十二条　违反本条例规定，施工图审查机构有下列行为之一的，由住房城乡建设主管部门责令改正，并处以一万元以上三万元以下罚款；情节严重的，由省住房城乡建设主管部门撤销其资格认定：
（一）超出认定的业务范围从事施工图审查的； 
（二）使用不具备执业资格的人员进行审查的； 
（三）未按照规定的审查内容进行审查的；  
（四）发现违法违规行为不及时上报住房城乡建设主管部门的。 
违反本条例规定，施工图审查机构出具虚假审查合格书的，审查合格书作废，由住房城乡建设主管部门没收违法所得，并处以三万元罚款；情节严重的，由省住房城乡建设主管部门撤销其资格认定。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081736ba7420174249947007093 := inBand 1000000 3000000
theorem rule_ff808081736ba7420174249947007093 (fen : Nat) :
    fine_ff808081736ba7420174249947007093 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736ba7420174249947007093 999999, fine_ff808081736ba7420174249947007093 1000000, fine_ff808081736ba7420174249947007093 3000000, fine_ff808081736ba7420174249947007093 3000001) =
    (false, true, true, false) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文
第四十二条　违反本条例规定，建设工程未依法进行地震安全性评价或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上人民政府地震工作主管部门责令建设单位限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def fine_ff8081818def4e1c018df8fe02c22d02 := inBand 3000000 30000000
theorem rule_ff8081818def4e1c018df8fe02c22d02 (fen : Nat) :
    fine_ff8081818def4e1c018df8fe02c22d02 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff8081818def4e1c018df8fe02c22d02 2999999, fine_ff8081818def4e1c018df8fe02c22d02 3000000, fine_ff8081818def4e1c018df8fe02c22d02 30000000, fine_ff8081818def4e1c018df8fe02c22d02 30000001) =
    (false, true, true, false) := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文
第二十五条　快递经营企业应当建立健全用户投诉申诉处理制度，依法及时处理用户提出的快递服务质量异议。
用户对快递服务质量不满意的，可以向快递经营企业投诉，快递经营企业接到投诉后应当及时处理，并自接到投诉之日起七日内告知投诉人。
用户对投诉处理结果不满意或者投诉没有得到及时处理的，可以向邮政管理机构申诉；邮政管理机构应当依法处理，并自接到申诉之日起三十日内作出答复。快递经营企业应当按照规定配合邮政管理机构处理用户申诉。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff808181927f12760192bc397db35266 := remaining .day 7
theorem rule_ff808181927f12760192bc397db35266 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192bc397db35266 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f12760192bc397db35266 .day 6, left_ff808181927f12760192bc397db35266 .day 7, left_ff808181927f12760192bc397db35266 .day 8, left_ff808181927f12760192bc397db35266 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文
第六十九条　违反本条例规定，慈善信托的受托人利用信托财产为自己谋取利益或者将信托财产转为其固有财产的，由县级以上人民政府民政部门责令限期改正，予以警告；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处以二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff80808177e75f8801788b6620f73f82 := inBand 2000000 20000000
theorem rule_ff80808177e75f8801788b6620f73f82 (fen : Nat) :
    fine_ff80808177e75f8801788b6620f73f82 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808177e75f8801788b6620f73f82 1999999, fine_ff80808177e75f8801788b6620f73f82 2000000, fine_ff80808177e75f8801788b6620f73f82 20000000, fine_ff80808177e75f8801788b6620f73f82 20000001) =
    (false, true, true, false) := by decide

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文
第二十条　技术合同生效后，申请认定登记的当事人应当持中文书面合同文本和有关附件，向技术合同认定登记机构申请认定登记。技术合同认定登记机构应当自收到中文书面合同文本和有关附件之日起十五日内完成认定登记事项。
技术合同认定登记机构收取技术合同认定登记费按照有关规定执行。对超范围、超标准的收费，当事人有权拒绝缴纳。
期限余量 · 「自收到中文书面合同文本和有关附件之日起十五日内」
-/
def left_4028abcc6127779301612830cad67459 := remaining .day 15
theorem rule_4028abcc6127779301612830cad67459 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612830cad67459 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612830cad67459 .day 14, left_4028abcc6127779301612830cad67459 .day 15, left_4028abcc6127779301612830cad67459 .day 16, left_4028abcc6127779301612830cad67459 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文
第十八条　被督导单位对督导结论有异议的，可以在收到督导结论之日起十五日内，向作出督导结论的教育督导机构申请复查。教育督导机构应当在收到复查申请之日起一个月内作出复查结论。被督导单位对复查结论仍有异议的，可以向设立该教育督导机构的人民政府或者上一级教育督导机构申诉。
期限余量 · 「十五日内」
-/
def left_ff8080816eb1afb8016ec0420ecf74f0 := remaining .day 15
theorem rule_ff8080816eb1afb8016ec0420ecf74f0 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0420ecf74f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ec0420ecf74f0 .day 14, left_ff8080816eb1afb8016ec0420ecf74f0 .day 15, left_ff8080816eb1afb8016ec0420ecf74f0 .day 16, left_ff8080816eb1afb8016ec0420ecf74f0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文
第六十六条　进行占地二万平方米以上的大型基本建设工程，或者在文物保护单位保护范围、建设控制地带内进行建设工程，未按照本条例规定进行考古调查、勘探的，由县级以上人民政府文物行政部门责令改正，给予警告；造成文物损坏或者其他严重后果的，对单位处五十万元以上五百万元以下的罚款，对个人处五万元以上五十万元以下的罚款，责令承担相关文物修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处五百万元以上一千万元以下的罚款，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819c46fcc5019c4fdf98b133c3 := inBand 5000000 50000000
theorem rule_ff8081819c46fcc5019c4fdf98b133c3 (fen : Nat) :
    fine_ff8081819c46fcc5019c4fdf98b133c3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c4fdf98b133c3 4999999, fine_ff8081819c46fcc5019c4fdf98b133c3 5000000, fine_ff8081819c46fcc5019c4fdf98b133c3 50000000, fine_ff8081819c46fcc5019c4fdf98b133c3 50000001) =
    (false, true, true, false) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文
第五十七条　县级以上人民政府应当建立旅游投诉统一受理转办机制，旅游、公安、交通运输、商务、文化、工商行政管理、质量技术监督、食品药品监督管理、价格等部门应当及时处理旅游投诉。
对旅游投诉实行首接负责制。旅游主管部门和有关部门接到旅游者的投诉，能够当场处理的，应当当场作出处理决定；不能当场处理的，属于本部门处理的事项，应当在三个工作日内作出是否受理的决定。决定受理的，应当自接到投诉之日起四十五日内作出处理决定，情况复杂的经行政负责人批准可以延长三十日作出处理决定，并回复投诉者；决定不予受理的，应当向投诉者说明理由。属于其他部门处理的事项，应当在三个工作日内移交有关部门，并告知投诉者，有关部门应当依法及时处理并将处理结果回复投诉人和移交投诉的部门。
期限余量 · 「自接到投诉之日起四十五日内」
-/
def left_4028abcc61277793016128364e5e7626 := remaining .day 45
theorem rule_4028abcc61277793016128364e5e7626 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128364e5e7626 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_4028abcc61277793016128364e5e7626 .day 44, left_4028abcc61277793016128364e5e7626 .day 45, left_4028abcc61277793016128364e5e7626 .day 46, left_4028abcc61277793016128364e5e7626 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第五十条　违反本条例规定，擅自为销售的无线电发射设备置入频率的，由无线电管理机构责令改正；拒不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808081736bb19d0174246910047318 := inBand 1000000 3000000
theorem rule_ff808081736bb19d0174246910047318 (fen : Nat) :
    fine_ff808081736bb19d0174246910047318 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736bb19d0174246910047318 999999, fine_ff808081736bb19d0174246910047318 1000000, fine_ff808081736bb19d0174246910047318 3000000, fine_ff808081736bb19d0174246910047318 3000001) =
    (false, true, true, false) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第七十七条　违反本条例规定，向未成年人提供文身服务的，由市场监督管理、卫生健康等部门按照职责分工责令改正，给予警告，并处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，并处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818189b5c3300189f7424faa1790 := inBand 1000000 3000000
theorem rule_ff80818189b5c3300189f7424faa1790 (fen : Nat) :
    fine_ff80818189b5c3300189f7424faa1790 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818189b5c3300189f7424faa1790 999999, fine_ff80818189b5c3300189f7424faa1790 1000000, fine_ff80818189b5c3300189f7424faa1790 3000000, fine_ff80818189b5c3300189f7424faa1790 3000001) =
    (false, true, true, false) := by decide

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文
第三十三条　违反本条例规定，机动车排放检验机构未按照国家规范建立或者保存机动车排放检验检测原始记录和报告的，由生态环境主管部门处一万元以上五万元以下的罚款。
违反本条例规定，机动车排放检验机构从事机动车排气污染维修治理业务的，由生态环境主管部门没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a01ecdc91640cb := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a01ecdc91640cb (fen : Nat) :
    fine_ff8081819ff541ea01a01ecdc91640cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a01ecdc91640cb 999999, fine_ff8081819ff541ea01a01ecdc91640cb 1000000, fine_ff8081819ff541ea01a01ecdc91640cb 5000000, fine_ff8081819ff541ea01a01ecdc91640cb 5000001) =
    (false, true, true, false) := by decide

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文
第三条　任何单位或者个人不得拼装机动车。
生产、销售拼装的机动车的，依照《中华人民共和国道路交通安全法》的规定处罚；构成犯罪的，依法追究刑事责任。
驾驶拼装的机动车上道路行驶的，由公安机关交通管理部门对车辆予以收缴，强制报废；对驾驶人处二百元以上二千元以下罚款，并吊销机动车驾驶证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a01ecc566340c8 := inBand 20000 200000
theorem rule_ff8081819ff541ea01a01ecc566340c8 (fen : Nat) :
    fine_ff8081819ff541ea01a01ecc566340c8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a01ecc566340c8 19999, fine_ff8081819ff541ea01a01ecc566340c8 20000, fine_ff8081819ff541ea01a01ecc566340c8 200000, fine_ff8081819ff541ea01a01ecc566340c8 200001) =
    (false, true, true, false) := by decide

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文
第十六条　村务监督委员会对村民委员会提出的村务公开具体方案有异议的，应当自村民委员会提出具体方案之日起五日内提出。村民委员会应当自收到异议之日起五日内给予答复；对确有问题的具体方案，应当及时纠正。
村民对村民委员会公布的村务公开方案有异议的，可以自方案公布之日起五日内通过村务监督委员会向村民委员会提出，也可以直接向村民委员会提出。村民委员会应当自收到异议之日起五日内给予答复。
期限余量 · 「自方案公布之日起五日内」
-/
def left_ff8080816eb1afb8016ebbe526532e29 := remaining .day 5
theorem rule_ff8080816eb1afb8016ebbe526532e29 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbe526532e29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816eb1afb8016ebbe526532e29 .day 4, left_ff8080816eb1afb8016ebbe526532e29 .day 5, left_ff8080816eb1afb8016ebbe526532e29 .day 6, left_ff8080816eb1afb8016ebbe526532e29 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文
第十六条　省、设区的市人民政府标准化行政主管部门应当组织对有关部门送审的地方标准草案以及相关资料进行审查，通过审查的，向社会公示；公示无异议或者异议不成立的，确定为地方标准，统一编号并发布。
省、设区的市人民政府标准化行政主管部门制定的地方标准，由省人民政府标准化行政主管部门统一报国务院标准化行政主管部门备案；设区的市人民政府标准化行政主管部门制定的地方标准，应当自标准发布之日起三十日内报省人民政府标准化行政主管部门。
期限余量 · 「自标准发布之日起三十日内」
-/
def left_ff80808172b5f24f01732d4a468f396b := remaining .day 30
theorem rule_ff80808172b5f24f01732d4a468f396b (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f01732d4a468f396b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5f24f01732d4a468f396b .day 29, left_ff80808172b5f24f01732d4a468f396b .day 30, left_ff80808172b5f24f01732d4a468f396b .day 31, left_ff80808172b5f24f01732d4a468f396b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文
第三十六条　违反本条例，有下列行为之一的，由县级以上档案行政管理部门给予警告；根据有关档案的价值和数量，对单位可以并处一万元以上十万元以下的罚款，对个人可以并处五百元以上五千元以下的罚款；造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任：
（一）损毁、丢失属于国家所有的档案的；
（二）擅自提供、抄录、公布、销毁属于国家所有的档案或者泄漏档案秘密的；
（三）涂改、伪造档案的。
拒绝、阻碍档案行政执法人员依法执行职务的，由公安机关依法予以处理；构成犯罪的依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127dbdb1d1aa5 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127dbdb1d1aa5 (fen : Nat) :
    fine_4028abcc61277793016127dbdb1d1aa5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127dbdb1d1aa5 999999, fine_4028abcc61277793016127dbdb1d1aa5 1000000, fine_4028abcc61277793016127dbdb1d1aa5 10000000, fine_4028abcc61277793016127dbdb1d1aa5 10000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第三十三条　既有建筑节能改造完成后，节能改造实施主体应当按照既有建筑节能改造标准组织验收，并应当自验收合格之日起十五日内报住房城乡建设主管部门备案。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff808081736ba7420174248bdb067048 := remaining .day 15
theorem rule_ff808081736ba7420174248bdb067048 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420174248bdb067048 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736ba7420174248bdb067048 .day 14, left_ff808081736ba7420174248bdb067048 .day 15, left_ff808081736ba7420174248bdb067048 .day 16, left_ff808081736ba7420174248bdb067048 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文
第十七条　在气象探测环境保护范围内新建、改建、扩建建设工程的，应当避免危害气象探测环境；确实无法避免的，建设单位应当按照国家有关规定向省气象主管机构报告，并提交下列有关材料：
（一）建设项目报告和设计规划图；
（二）涉及无线电系统的，应当提供电磁兼容分析报告；
（三）拟采取的补救措施；
（四）其他相关材料。
省气象主管机构应当自受理之日起二十日内依法作出决定。决定同意的，同时告知建设单位应当采取的补救措施；决定不同意的，应当说明理由。建设单位未征得省气象主管机构同意或者未落实补救措施的，有关部门不得批准开工建设。
期限余量 · 「自受理之日起二十日内」
-/
def left_4028abcc61277793016127c6dec507b2 := remaining .day 20
theorem rule_4028abcc61277793016127c6dec507b2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c6dec507b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127c6dec507b2 .day 19, left_4028abcc61277793016127c6dec507b2 .day 20, left_4028abcc61277793016127c6dec507b2 .day 21, left_4028abcc61277793016127c6dec507b2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文
第五十四条　违反本条例规定，生产建设单位未按照规定编制水土保持设施设计篇章的，由县级以上人民政府水行政主管部门责令限期改正；逾期未改正而开工建设的，处五万元以上二十万元以下的罚款。
违反本条例规定，生产建设单位未按照规定在项目建设前期工程实施前履行告知义务的，由县级以上人民政府水行政主管部门责令改正。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081818def544c018df8e6795c49a8 := inBand 5000000 20000000
theorem rule_ff8081818def544c018df8e6795c49a8 (fen : Nat) :
    fine_ff8081818def544c018df8e6795c49a8 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818def544c018df8e6795c49a8 4999999, fine_ff8081818def544c018df8e6795c49a8 5000000, fine_ff8081818def544c018df8e6795c49a8 20000000, fine_ff8081818def544c018df8e6795c49a8 20000001) =
    (false, true, true, false) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第七十四条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停产停业：
（一）按照生态环境影响报告书、生态环境影响报告表和审批意见的要求，需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，未将初期雨水收集处理，直接向外环境排放的；
（二）涉及重金属污染的企业事业单位和其他生产经营者未落实重金属安全防控措施，对废水进行分类处理并对含重金属污泥进行处置的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a01ed6faa75815 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a01ed6faa75815 (fen : Nat) :
    fine_ff8081819ff54a6401a01ed6faa75815 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a01ed6faa75815 1999999, fine_ff8081819ff54a6401a01ed6faa75815 2000000, fine_ff8081819ff54a6401a01ed6faa75815 20000000, fine_ff8081819ff54a6401a01ed6faa75815 20000001) =
    (false, true, true, false) := by decide

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文
第四十五条　违反本条例规定，未经有管辖权的水行政主管部门批准，在水库、大坝、灌区工程管理范围内建设桥梁、码头和其他拦水、跨水、临水工程建筑物、构筑物，铺设跨水工程管道、缆线的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除；逾期不拆除的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a01ed7aa3e410d := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a01ed7aa3e410d (fen : Nat) :
    fine_ff8081819ff541ea01a01ed7aa3e410d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a01ed7aa3e410d 999999, fine_ff8081819ff541ea01a01ed7aa3e410d 1000000, fine_ff8081819ff541ea01a01ed7aa3e410d 10000000, fine_ff8081819ff541ea01a01ed7aa3e410d 10000001) =
    (false, true, true, false) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第五十三条　违反本条例规定，渡口运营人未按照渡船核定的载客、载货定额售票、检票的，由交通运输主管部门责令改正，给予警告，并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a01ed64f703ca7 := inBand 200000 500000
theorem rule_ff8081819ff54ab801a01ed64f703ca7 (fen : Nat) :
    fine_ff8081819ff54ab801a01ed64f703ca7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a01ed64f703ca7 199999, fine_ff8081819ff54ab801a01ed64f703ca7 200000, fine_ff8081819ff54ab801a01ed64f703ca7 500000, fine_ff8081819ff54ab801a01ed64f703ca7 500001) =
    (false, true, true, false) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第四十条　违反本条例规定，有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正，处一千元以上三千元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚：
（一）采取锁闭车辆门窗、安装影响检测的装置等方式逃避、干扰检测的；
（二）采取超低速行驶、急刹车、多车辆并排、首尾紧随、偏离称重装置边轮通过等方式干扰检测的。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8081818364d9030183ea102ab90f99 := inBand 100000 300000
theorem rule_ff8081818364d9030183ea102ab90f99 (fen : Nat) :
    fine_ff8081818364d9030183ea102ab90f99 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081818364d9030183ea102ab90f99 99999, fine_ff8081818364d9030183ea102ab90f99 100000, fine_ff8081818364d9030183ea102ab90f99 300000, fine_ff8081818364d9030183ea102ab90f99 300001) =
    (false, true, true, false) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十三条　违反本条例，出海船舶有下列情形之一的，由公安边防机关处以三千元以上一万元以下罚款：
（一）未按照规定申领出海边防证件的；
（二）进行更新改造或者改变用途、买卖、转让、租借、报废、灭失，未按照规定向公安边防机关申请办理变更或者注销手续的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c499400571 := inBand 300000 1000000
theorem rule_4028abcc61277793016127c499400571 (fen : Nat) :
    fine_4028abcc61277793016127c499400571 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c499400571 299999, fine_4028abcc61277793016127c499400571 300000, fine_4028abcc61277793016127c499400571 1000000, fine_4028abcc61277793016127c499400571 1000001) =
    (false, true, true, false) := by decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文
第十六条　申请人对法律援助机构不予援助的决定有异议的，可以自接到通知之日起三十日内向主管该法律援助机构的司法行政部门提出。司法行政部门应当自收到异议之日起五个工作日内进行审查，作出书面审查意见。
申请人对司法行政部门作出的书面审查意见不服的，可以自收到书面审查意见之日起六十日内向上一级司法行政部门申请复核。
期限余量 · 「自接到通知之日起三十日内」
-/
def left_4028abcc61277793016128350d227513 := remaining .day 30
theorem rule_4028abcc61277793016128350d227513 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128350d227513 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128350d227513 .day 29, left_4028abcc61277793016128350d227513 .day 30, left_4028abcc61277793016128350d227513 .day 31, left_4028abcc61277793016128350d227513 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文
第五十三条　违反本条例规定，擅自发布本省行政区域内的重要自然和人文地理实体的位置、高程、深度、面积、长度，以及冠以"山东""山东省"等字样的地理信息数据的，由设区的市、县（市）人民政府自然资源主管部门责令改正，给予警告，并可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816fbc57c101702d5f474f483a := inBand 1000000 5000000
theorem rule_ff8080816fbc57c101702d5f474f483a (fen : Nat) :
    fine_ff8080816fbc57c101702d5f474f483a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c101702d5f474f483a 999999, fine_ff8080816fbc57c101702d5f474f483a 1000000, fine_ff8080816fbc57c101702d5f474f483a 5000000, fine_ff8080816fbc57c101702d5f474f483a 5000001) =
    (false, true, true, false) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文
第五十二条　违反本条例规定，船舶、设施、民用航空器有下列情形之一的，由相关主管机关对其所有人、经营人或者管理人处以二万元以上十万元以下罚款，对船长或者设施、民用航空器的主要管理负责人处以二千元以上一万元以下罚款；情节严重的，暂扣或者吊销其适任证书；构成犯罪的，依法追究刑事责任：
（一）收到海上风险预警信息和其他风险预报、预警信息后，未采取相应的安全防范措施，或者违反相关禁限航规定，导致发生海上险情事故的；
（二）发现海上人员遇险或者收到海上求救信息，不及时向搜救中心报告的；
（三）发生碰撞事故的船舶、设施未救助遇险人员，或者在不严重危及自身安全的情况下擅自离开事故现场的；
（四）突发事件发生海域附近的船舶、设施收到求救信息或者发现有人遇险时，在不严重危及自身安全的情况下，未积极履行救助遇险人员义务的；
（五）未经海上搜救中心同意，擅自退出海上搜寻救助行动的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5b96c128b4c016e106880fd5568 := inBand 2000000 10000000
theorem rule_2c90e5b96c128b4c016e106880fd5568 (fen : Nat) :
    fine_2c90e5b96c128b4c016e106880fd5568 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016e106880fd5568 1999999, fine_2c90e5b96c128b4c016e106880fd5568 2000000, fine_2c90e5b96c128b4c016e106880fd5568 10000000, fine_2c90e5b96c128b4c016e106880fd5568 10000001) =
    (false, true, true, false) := by decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文
第二十三条　违反本条例第十四条第一款、第二款规定的，由渔业渔政主管部门责令改正，处二万元以上五万元以下的罚款；拒不改正的，处五万元以上十万元以下的罚款，责令停产停业整顿。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081819c46fcc5019c4fe5284d3401 := inBand 2000000 5000000
theorem rule_ff8081819c46fcc5019c4fe5284d3401 (fen : Nat) :
    fine_ff8081819c46fcc5019c4fe5284d3401 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c4fe5284d3401 1999999, fine_ff8081819c46fcc5019c4fe5284d3401 2000000, fine_ff8081819c46fcc5019c4fe5284d3401 5000000, fine_ff8081819c46fcc5019c4fe5284d3401 5000001) =
    (false, true, true, false) := by decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文
第九条　海洋功能区划经批准后，当地人民政府应当自批准之日起三十个工作日内向社会公布，但涉及国家秘密的部分除外。
期限余量 · 「自批准之日起三十个工作日内」
-/
def left_4028abcc6127779301612848916e079e := remaining .workday 30
theorem rule_4028abcc6127779301612848916e079e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612848916e079e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc6127779301612848916e079e .workday 29, left_4028abcc6127779301612848916e079e .workday 30, left_4028abcc6127779301612848916e079e .workday 31, left_4028abcc6127779301612848916e079e .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第二十七条　经营者提供的商品或者服务不符合质量要求的，应当依法履行退货、更换、修理等义务，不得故意拖延。自国家规定或者当事人约定期限届满之日起十五日内未履行相关义务的，视为故意拖延。
经营者自收到商品之日起三十日内无正当理由未完成修理的，应当履行退货或者更换义务，国家和省对修理期限另有规定的除外。
因没有相同型号、规格的商品，不能满足消费者换货要求的，经营者应当履行退货义务。
经营者履行退货义务，应当按照发票价格一次性退清货款；履行退货、更换、修理义务，应当向消费者出具相应记录，并承担消费者运输、交通、误工等必要费用。
期限余量 · 「自国家规定或者当事人约定期限届满之日起十五日内」
-/
def left_4028abcc6127779301612888c2c43fd8 := remaining .day 15
theorem rule_4028abcc6127779301612888c2c43fd8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612888c2c43fd8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612888c2c43fd8 .day 14, left_4028abcc6127779301612888c2c43fd8 .day 15, left_4028abcc6127779301612888c2c43fd8 .day 16, left_4028abcc6127779301612888c2c43fd8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十条　违反本条例规定，公众聚集场所未悬挂消防安全检查意见书的，由县级以上人民政府消防救援机构责令限期改正；逾期未改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819aedd494019b354cc2ce0838 := inBand 100000 500000
theorem rule_ff8081819aedd494019b354cc2ce0838 (fen : Nat) :
    fine_ff8081819aedd494019b354cc2ce0838 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819aedd494019b354cc2ce0838 99999, fine_ff8081819aedd494019b354cc2ce0838 100000, fine_ff8081819aedd494019b354cc2ce0838 500000, fine_ff8081819aedd494019b354cc2ce0838 500001) =
    (false, true, true, false) := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第十四条　价格认定机构应当自收到价格认定协助书以及相关资料之日起三个工作日内决定受理或者不予受理；不予受理的，应当出具不予受理通知书并说明理由。
期限余量 · 「自收到价格认定协助书以及相关资料之日起三个工作日内」
-/
def left_ff80818190734f1d0190c3e94dc97b38 := remaining .workday 3
theorem rule_ff80818190734f1d0190c3e94dc97b38 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190c3e94dc97b38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818190734f1d0190c3e94dc97b38 .workday 2, left_ff80818190734f1d0190c3e94dc97b38 .workday 3, left_ff80818190734f1d0190c3e94dc97b38 .workday 4, left_ff80818190734f1d0190c3e94dc97b38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文
第五十九条　违反本条例规定，有下列行为之一的，由交通港口管理部门按照下列规定予以处罚：\
（一）未经批准，变更港口岸线使用范围、功能的，责令限期改正，可以处一万元以上三万元以下的罚款；逾期不改正的，撤销港口岸线使用批准文件；\
（二）未经批准，临时使用港口岸线的，责令限期改正，可以处一万元以上三万元以下的罚款；\
（三）转让、出借或者出租港口经营许可证的，处五千元以上二万元以下的罚款；情节严重的，吊销港口经营许可证；\
（四）港口经营人擅自为交通港口管理部门或者海事管理机构通报的违规船舶提供装卸服务的，责令改正，可以处三万元以下的罚款；有违法所得的，没收违法所得；\
（五）港口经营人超越经认可的作业范围从事危险货物港口作业的，责令限期改正；逾期不改正的，可以处五千元以上二万元以下的罚款；\
（六）取得港口经营许可证的港口经营人不再具备法定许可条件的，责令限期整改；经限期整改仍未达到法定许可条件的，依法吊销其港口经营许可证；\
（七）作业委托人未向港口经营人如实申报危险货物的名称、数量、适用包装、危害特性或者在委托作业的普通货物中夹带危险货物的，可以处三千元以上三万元以下的罚款；造成严重后果，构成犯罪的，依法追究刑事责任；\
（八）缴费义务人未按规定缴纳港口行政事业性收费的，责令限期补缴；逾期仍不缴纳的，依法申请人民法院强制执行。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161283ca0b67c15 := inBand 300000 3000000
theorem rule_4028abcc612777930161283ca0b67c15 (fen : Nat) :
    fine_4028abcc612777930161283ca0b67c15 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc612777930161283ca0b67c15 299999, fine_4028abcc612777930161283ca0b67c15 300000, fine_4028abcc612777930161283ca0b67c15 3000000, fine_4028abcc612777930161283ca0b67c15 3000001) =
    (false, true, true, false) := by decide

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文
第四十九条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上人民政府林业等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a01ed3cb5c57ff := inBand 50000 200000
theorem rule_ff8081819ff54a6401a01ed3cb5c57ff (fen : Nat) :
    fine_ff8081819ff54a6401a01ed3cb5c57ff fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a01ed3cb5c57ff 49999, fine_ff8081819ff54a6401a01ed3cb5c57ff 50000, fine_ff8081819ff54a6401a01ed3cb5c57ff 200000, fine_ff8081819ff54a6401a01ed3cb5c57ff 200001) =
    (false, true, true, false) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第三十八条　燃气管理部门应当建立举报和投诉制度，公开举报和投诉电话、信箱或者电子邮件地址，受理有关燃气安全、收费标准和服务质量的举报和投诉，并自收到举报或者投诉之日起十五日内予以处理。
期限余量 · 「自收到举报或者投诉之日起十五日内」
-/
def left_ff80818180adcdb90180d10f4e2564c0 := remaining .day 15
theorem rule_ff80818180adcdb90180d10f4e2564c0 (used : Nat) :
    (∃ r : Int, left_ff80818180adcdb90180d10f4e2564c0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818180adcdb90180d10f4e2564c0 .day 14, left_ff80818180adcdb90180d10f4e2564c0 .day 15, left_ff80818180adcdb90180d10f4e2564c0 .day 16, left_ff80818180adcdb90180d10f4e2564c0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第九条　建设单位办理商品房预售许可证或者商品房现售备案前，应当向物业主管部门申请划分物业服务区域。
物业主管部门应当自受理申请之日起二十日内，在征求街道办事处、乡镇人民政府等单位的意见后进行划分登记，并告知建设单位。建设单位应当将划定的物业服务区域向物业买受人明示。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081817e008c43017e0e3e63aa2fe9 := remaining .day 20
theorem rule_ff8081817e008c43017e0e3e63aa2fe9 (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e0e3e63aa2fe9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817e008c43017e0e3e63aa2fe9 .day 19, left_ff8081817e008c43017e0e3e63aa2fe9 .day 20, left_ff8081817e008c43017e0e3e63aa2fe9 .day 21, left_ff8081817e008c43017e0e3e63aa2fe9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文
第四十四条　违反本条例规定，生活垃圾收集、运输单位将已经分类的生活垃圾混装混运的，由县级人民政府生活垃圾主管部门责令改正；情节严重的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a01ed2f0d540ea := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a01ed2f0d540ea (fen : Nat) :
    fine_ff8081819ff541ea01a01ed2f0d540ea fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a01ed2f0d540ea 4999999, fine_ff8081819ff541ea01a01ed2f0d540ea 5000000, fine_ff8081819ff541ea01a01ed2f0d540ea 50000000, fine_ff8081819ff541ea01a01ed2f0d540ea 50000001) =
    (false, true, true, false) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第五十四条　违反本条例第四十一条第一、三、四、五项规定的，由电力管理部门责令改正，并处一万元以上五万元以下罚款。给用户造成人身财产损害的，依法承担赔偿责任。
违反本条例第四十一条第二项规定的，由价格主管部门给予警告，责令返还违法收取的费用，并处违法收取费用一倍以上五倍以下的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818190734f1d0190c3d8ceff7acb := inBand 1000000 5000000
theorem rule_ff80818190734f1d0190c3d8ceff7acb (fen : Nat) :
    fine_ff80818190734f1d0190c3d8ceff7acb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818190734f1d0190c3d8ceff7acb 999999, fine_ff80818190734f1d0190c3d8ceff7acb 1000000, fine_ff80818190734f1d0190c3d8ceff7acb 5000000, fine_ff80818190734f1d0190c3d8ceff7acb 5000001) =
    (false, true, true, false) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文
第三十一条　省财政部门应当在省级决算批准之日起二十日内，批复省级各预算部门、单位的决算，并报省人大常委会备案。
期限余量 · 「二十日内」
-/
def left_4028abcc6127779301612814aa985549 := remaining .day 20
theorem rule_4028abcc6127779301612814aa985549 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612814aa985549 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612814aa985549 .day 19, left_4028abcc6127779301612814aa985549 .day 20, left_4028abcc6127779301612814aa985549 .day 21, left_4028abcc6127779301612814aa985549 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第四十三条　违反本条例规定，妨碍、阻碍管道企业进行日常巡护、检测、维修保养等作业活动的，由县级人民政府管道保护主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80808177e75f880178206f83c13974 := inBand 20000 100000
theorem rule_ff80808177e75f880178206f83c13974 (fen : Nat) :
    fine_ff80808177e75f880178206f83c13974 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808177e75f880178206f83c13974 19999, fine_ff80808177e75f880178206f83c13974 20000, fine_ff80808177e75f880178206f83c13974 100000, fine_ff80808177e75f880178206f83c13974 100001) =
    (false, true, true, false) := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第四十条　据以认定信用主体失信状态的判决、裁定或者行政决定等法律文书被有关国家机关撤销或者变更的，原公共信用信息提供单位、市场信用信息采集单位应当撤销或者变更其相关失信信息，并自撤销或者变更之日起三个工作日内向公共信用信息平台报送，公共信用信息平台应当及时撤销或者变更该信息。
期限余量 · 「自撤销或者变更之日起三个工作日内」
-/
def left_ff808081736ba74201742ec42ef47629 := remaining .workday 3
theorem rule_ff808081736ba74201742ec42ef47629 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201742ec42ef47629 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808081736ba74201742ec42ef47629 .workday 2, left_ff808081736ba74201742ec42ef47629 .workday 3, left_ff808081736ba74201742ec42ef47629 .workday 4, left_ff808081736ba74201742ec42ef47629 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第十八条　违反本规定，组织、介绍妊娠妇女进行非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠的，由县级以上人民政府人口和计划生育行政部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612889cc25409b := inBand 500000 5000000
theorem rule_4028abcc6127779301612889cc25409b (fen : Nat) :
    fine_4028abcc6127779301612889cc25409b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612889cc25409b 499999, fine_4028abcc6127779301612889cc25409b 500000, fine_4028abcc6127779301612889cc25409b 5000000, fine_4028abcc6127779301612889cc25409b 5000001) =
    (false, true, true, false) := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第三十八条　吸毒人员可以自行到具有资质的戒毒医疗机构接受戒毒治疗。
戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议，并自协议签订之日起五个工作日内将有关信息向所在地县（市、区）人民政府公安机关报告。
期限余量 · 「自协议签订之日起五个工作日内」
-/
def left_4028abcc612777930161283037ac73c0 := remaining .workday 5
theorem rule_4028abcc612777930161283037ac73c0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283037ac73c0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161283037ac73c0 .workday 4, left_4028abcc612777930161283037ac73c0 .workday 5, left_4028abcc612777930161283037ac73c0 .workday 6, left_4028abcc612777930161283037ac73c0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第三十一条　种子生产经营许可证应当载明生产经营者名称、地址、法定代表人、生产种子的品种与地点、种子经营的范围、有效期限、有效区域等事项。记载事项发生变更的，应当自变更之日起三十日内，向原发证机关申请变更登记。
除法律另有规定外，禁止任何单位和个人无种子生产经营许可证或者违反种子生产经营许可证的规定生产、经营种子。禁止伪造、变造、买卖、租借种子生产经营许可证。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5b96a292396016a2a0ed82f00ae := remaining .day 30
theorem rule_2c90e5b96a292396016a2a0ed82f00ae (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a2a0ed82f00ae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96a292396016a2a0ed82f00ae .day 29, left_2c90e5b96a292396016a2a0ed82f00ae .day 30, left_2c90e5b96a292396016a2a0ed82f00ae .day 31, left_2c90e5b96a292396016a2a0ed82f00ae .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文
第六十条　从事政策性粮食经营活动，虚报粮食收储数量，或者挤占、挪用、克扣财政补贴、信贷资金的，由县级以上人民政府粮食和储备主管部门责令改正，给予警告，没收违法所得，并处五十万元以上二百万元以下罚款；情节严重的，并处二百万元以上五百万元以下罚款。
罚款区间 · 「二百万元以上五百万元以下罚款」
-/
def fine_ff80818198a7ecd40198f4d5b22323c5 := inBand 200000000 500000000
theorem rule_ff80818198a7ecd40198f4d5b22323c5 (fen : Nat) :
    fine_ff80818198a7ecd40198f4d5b22323c5 fen = true ↔ 200000000 ≤ fen ∧ fen - 200000000 ≤ 300000000 :=
  offset_iff 200000000 500000000 fen (by decide)
example : (fine_ff80818198a7ecd40198f4d5b22323c5 199999999, fine_ff80818198a7ecd40198f4d5b22323c5 200000000, fine_ff80818198a7ecd40198f4d5b22323c5 500000000, fine_ff80818198a7ecd40198f4d5b22323c5 500000001) =
    (false, true, true, false) := by decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文
第四十二条　捐赠人有权向接受捐赠的红十字会查询、复制其捐赠款物管理、使用的有关资料；红十字会应当在收到捐赠人要求之日起二十个工作日内如实提供有关资料。
县级以上红十字会对按照捐赠协议接受的捐赠款物，应当及时主动向捐赠人反馈管理、使用情况。
接受捐赠的红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠款物的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向人民政府民政部门投诉、举报或者依法向人民法院提起诉讼。接受投诉、举报的单位应当及时调查处理，并将调查处理结果反馈给举报人。
期限余量 · 「二十个工作日内」
-/
def left_ff8081818180a12d01819387fb181db3 := remaining .workday 20
theorem rule_ff8081818180a12d01819387fb181db3 (used : Nat) :
    (∃ r : Int, left_ff8081818180a12d01819387fb181db3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818180a12d01819387fb181db3 .workday 19, left_ff8081818180a12d01819387fb181db3 .workday 20, left_ff8081818180a12d01819387fb181db3 .workday 21, left_ff8081818180a12d01819387fb181db3 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第四十三条　违反本条例规定，污损、破坏或者擅自移动、拆除红色文化保护单位标志的，由文化和旅游主管部门、退役军人工作主管部门按照各自职责给予警告，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff808081752b7d430176b66d88c5435a := inBand 20000 200000
theorem rule_ff808081752b7d430176b66d88c5435a (fen : Nat) :
    fine_ff808081752b7d430176b66d88c5435a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808081752b7d430176b66d88c5435a 19999, fine_ff808081752b7d430176b66d88c5435a 20000, fine_ff808081752b7d430176b66d88c5435a 200000, fine_ff808081752b7d430176b66d88c5435a 200001) =
    (false, true, true, false) := by decide

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文
第六条　统计检查机构和统计检查员依法行使职权，受法律保护，任何单位或个人不得干涉。
统计检查员履行统计检查职责时，应出示《统计检查员证》。
统计检查机构和统计检查员在执行任务时，有权发出《统计检查查询书》，被检查单位应当自接到《统计检查查询书》之日起十日内对所查询的问题如实答复。无正当理由逾期不答复的，按拒报统计资料处理。
统计检查机构和统计检查员在执行检查任务时，有权检查核实被检查者的统计报表、统计台帐、原始记录及有关的会计等资料；在上述资料可能被转移、隐匿或毁弃的情况下，经统计检查机构负责人批准，可以登记保存，并在七日内进行处理；统计检查机构和统计检查员对被检查者要求保密的资料，应当依法予以保密。
期限余量 · 「自接到《统计检查查询书》之日起十日内」
-/
def left_ff8080816eb1afb8016ebf592ff24d07 := remaining .day 10
theorem rule_ff8080816eb1afb8016ebf592ff24d07 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf592ff24d07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebf592ff24d07 .day 9, left_ff8080816eb1afb8016ebf592ff24d07 .day 10, left_ff8080816eb1afb8016ebf592ff24d07 .day 11, left_ff8080816eb1afb8016ebf592ff24d07 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第二十五条　职业病诊断机构和用人单位对初次确诊的职业病病例和因职业病死亡的病例，应当自确诊或者死亡之日起三十日内向当地县级卫生行政部门报告。
期限余量 · 「自确诊或者死亡之日起三十日内」
-/
def left_4028abcc61277793016128895a724039 := remaining .day 30
theorem rule_4028abcc61277793016128895a724039 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128895a724039 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128895a724039 .day 29, left_4028abcc61277793016128895a724039 .day 30, left_4028abcc61277793016128895a724039 .day 31, left_4028abcc61277793016128895a724039 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第三十八条　违反本条例规定，在穿越河道的输水工程保护范围内从事拦河筑坝、采砂、淘金等行为的，由有管辖权的水行政主管部门责令停止违法行为，没收非法所得，并可处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a01eceb7283c74 := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a01eceb7283c74 (fen : Nat) :
    fine_ff8081819ff54ab801a01eceb7283c74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a01eceb7283c74 4999999, fine_ff8081819ff54ab801a01eceb7283c74 5000000, fine_ff8081819ff54ab801a01eceb7283c74 10000000, fine_ff8081819ff54ab801a01eceb7283c74 10000001) =
    (false, true, true, false) := by decide

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文
第四十三条　违反本条例规定，能源生产经营单位有下列情形之一的，由节能主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款：
（一）低于市场价格向本单位职工提供能源的；
（二）向本单位职工按照能源消费量给予补贴的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a01ecf972f3c77 := inBand 5000000 20000000
theorem rule_ff8081819ff54ab801a01ecf972f3c77 (fen : Nat) :
    fine_ff8081819ff54ab801a01ecf972f3c77 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a01ecf972f3c77 4999999, fine_ff8081819ff54ab801a01ecf972f3c77 5000000, fine_ff8081819ff54ab801a01ecf972f3c77 20000000, fine_ff8081819ff54ab801a01ecf972f3c77 20000001) =
    (false, true, true, false) := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文
第四十条　违反本条例规定，用药人未按照规定报告疑似药品不良反应的，责令限期改正，给予警告；逾期不改正的，处以五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817e00906b017e0e42a1f23072 := inBand 5000000 50000000
theorem rule_ff8081817e00906b017e0e42a1f23072 (fen : Nat) :
    fine_ff8081817e00906b017e0e42a1f23072 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817e00906b017e0e42a1f23072 4999999, fine_ff8081817e00906b017e0e42a1f23072 5000000, fine_ff8081817e00906b017e0e42a1f23072 50000000, fine_ff8081817e00906b017e0e42a1f23072 50000001) =
    (false, true, true, false) := by decide

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文
第二十九条　著作权行政管理部门应当自收到纠纷调解申请书七日内决定是否受理；决定受理的，应当在七日内将申请书副本发送被申请人。被申请人应当自收到申请书副本之日起十五日内就是否同意调解书面答复著作权行政管理部门。同意调解的，应当一并提交答辩书及其副本。
期限余量 · 「自收到申请书副本之日起十五日内」
-/
def left_4028abcc612777930161288a960c4151 := remaining .day 15
theorem rule_4028abcc612777930161288a960c4151 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288a960c4151 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161288a960c4151 .day 14, left_4028abcc612777930161288a960c4151 .day 15, left_4028abcc612777930161288a960c4151 .day 16, left_4028abcc612777930161288a960c4151 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第二十八条　行政执法监督机关在监督检查中发现行政执法行为违法或者不当的，应当发出《行政执法监督意见书》。有关行政执法机关应当自收到《行政执法监督意见书》之日起三十日内，自行纠正违法或者不当的行政执法行为。
期限余量 · 「自收到《行政执法监督意见书》之日起三十日内」
-/
def left_ff8081819ff54a6401a0a812ef46695b := remaining .day 30
theorem rule_ff8081819ff54a6401a0a812ef46695b (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0a812ef46695b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0a812ef46695b .day 29, left_ff8081819ff54a6401a0a812ef46695b .day 30, left_ff8081819ff54a6401a0a812ef46695b .day 31, left_ff8081819ff54a6401a0a812ef46695b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文
第十四条　申请人、举荐人对不予确认的书面决定有异议的，可以自收到该书面决定之日起十日内，向上一级见义勇为确认机构申请再次确认。上一级见义勇为确认机构应当自收到再次确认申请之日起三十日内，组织评审或者重新评审。
对依照前款规定重新作出的不予确认的书面决定仍有异议的，见义勇为确认机构不予受理。
期限余量 · 「自收到再次确认申请之日起三十日内」
-/
def left_4028abcc61277793016127c765f80840 := remaining .day 30
theorem rule_4028abcc61277793016127c765f80840 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c765f80840 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c765f80840 .day 29, left_4028abcc61277793016127c765f80840 .day 30, left_4028abcc61277793016127c765f80840 .day 31, left_4028abcc61277793016127c765f80840 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文
第七条　知道或者应当知道是无合法来源的渔获物，仍然收购、转载、代冻、销售、加工的，由县级以上人民政府渔业、市场监督管理等部门按照职责，没收渔获物和违法所得，并处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff80808177e75f880177ec7d2d0b0662 := inBand 2000000 10000000
theorem rule_ff80808177e75f880177ec7d2d0b0662 (fen : Nat) :
    fine_ff80808177e75f880177ec7d2d0b0662 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880177ec7d2d0b0662 1999999, fine_ff80808177e75f880177ec7d2d0b0662 2000000, fine_ff80808177e75f880177ec7d2d0b0662 10000000, fine_ff80808177e75f880177ec7d2d0b0662 10000001) =
    (false, true, true, false) := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第三十条　计量检验结果应当及时告知被检查者。被检查者对检验结果有异议的，可以在接到检验结果之日起十五个工作日内，书面向实施检查的市场监督管理部门或者其上级市场监督管理部门提出复检申请。
市场监督管理部门应当自接到复检申请之日起十个工作日内组织调查。具备复检条件的，应当另行指定计量技术机构对原样品或者备用样品进行复检，并做出复检结论；不具备复检条件的，应当在复检报告中载明。复检费用由责任方承担。
期限余量 · 「自接到复检申请之日起十个工作日内」
-/
def left_ff808081736bb19d0174247f626a7357 := remaining .workday 10
theorem rule_ff808081736bb19d0174247f626a7357 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174247f626a7357 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d0174247f626a7357 .workday 9, left_ff808081736bb19d0174247f626a7357 .workday 10, left_ff808081736bb19d0174247f626a7357 .workday 11, left_ff808081736bb19d0174247f626a7357 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第十九条　县级以上人民政府财政部门在监督检查工作结束前，应当就监督检查工作的基本情况、被监督主体存在的问题及相关证据材料等事项书面征求被监督主体的意见。被监督主体有异议的，应当自收到书面征求意见之日起五日内提出书面意见；在规定期限内未提出书面意见的，视为无异议。
期限余量 · 「自收到书面征求意见之日起五日内」
-/
def left_4028abcc61277793016127c7c9ee08a1 := remaining .day 5
theorem rule_4028abcc61277793016127c7c9ee08a1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c7c9ee08a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127c7c9ee08a1 .day 4, left_4028abcc61277793016127c7c9ee08a1 .day 5, left_4028abcc61277793016127c7c9ee08a1 .day 6, left_4028abcc61277793016127c7c9ee08a1 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文
第三十七条　采取弄虚作假等不正当手段，骗取资源综合利用认定证书和政策优惠的，由资源综合利用行政主管部门收缴证书，取消资格；财政等有关部门依法追缴其骗取的优惠税（费）款，并处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161287238c93042 := inBand 1000000 5000000
theorem rule_4028abcc612777930161287238c93042 (fen : Nat) :
    fine_4028abcc612777930161287238c93042 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161287238c93042 999999, fine_4028abcc612777930161287238c93042 1000000, fine_4028abcc612777930161287238c93042 5000000, fine_4028abcc612777930161287238c93042 5000001) =
    (false, true, true, false) := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十四条　违反本条例规定，电信业务经营者未按照国家规定设置安全防护设施或者警示标识的，由通信主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff80808175265dd401758bd2524353f1 := inBand 500000 2000000
theorem rule_ff80808175265dd401758bd2524353f1 (fen : Nat) :
    fine_ff80808175265dd401758bd2524353f1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808175265dd401758bd2524353f1 499999, fine_ff80808175265dd401758bd2524353f1 500000, fine_ff80808175265dd401758bd2524353f1 2000000, fine_ff80808175265dd401758bd2524353f1 2000001) =
    (false, true, true, false) := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第二十一条　从事城市公共汽（电）车客运经营应当向所在地设区的市或者县（市、区）人民政府交通运输主管部门或者其他有关部门提出申请，并具备下列条件：
（一）有企业法人资格；
（二）有符合运营要求的车辆、设施和资金；
（三）有符合规定的驾驶人员以及与运营业务相适应的其他专业人员和管理人员；
（四）有健全的安全生产管理制度和服务质量保障措施。
交通运输主管部门或者其他有关部门应当综合考虑企业条件、运力配置、社会公众出行需求等因素，自受理申请之日起二十个工作日内作出许可或者不予许可的决定。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff80818180adcc8a0180d11251fc6d8d := remaining .workday 20
theorem rule_ff80818180adcc8a0180d11251fc6d8d (used : Nat) :
    (∃ r : Int, left_ff80818180adcc8a0180d11251fc6d8d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818180adcc8a0180d11251fc6d8d .workday 19, left_ff80818180adcc8a0180d11251fc6d8d .workday 20, left_ff80818180adcc8a0180d11251fc6d8d .workday 21, left_ff80818180adcc8a0180d11251fc6d8d .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第二十七条　违反本条例第二十三条规定的，由县级以上卫生行政部门处以三千元以上三万元以下的罚款；有违法所得的，并处没收违法所得；构成犯罪的，依法追究刑事责任；对负有责任的医务人员由县级以上卫生行政部门依据《中华人民共和国执业医师法》的规定，吊销其执业证书。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_4028abcc6127779301612889739f4054 := inBand 300000 3000000
theorem rule_4028abcc6127779301612889739f4054 (fen : Nat) :
    fine_4028abcc6127779301612889739f4054 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612889739f4054 299999, fine_4028abcc6127779301612889739f4054 300000, fine_4028abcc6127779301612889739f4054 3000000, fine_4028abcc6127779301612889739f4054 3000001) =
    (false, true, true, false) := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第六十一条　违反本条例规定，未征得铁路运输企业同意，在铁路线路安全保护区内架设或者埋置电力、通信线路电缆、管道设施、穿凿通过铁路路基的地下坑道的，由县级人民政府有关部门或者铁路监管部门责令限期改正，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808177e75f8801788b67d6043faa := inBand 1000000 5000000
theorem rule_ff80808177e75f8801788b67d6043faa (fen : Nat) :
    fine_ff80808177e75f8801788b67d6043faa fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e75f8801788b67d6043faa 999999, fine_ff80808177e75f8801788b67d6043faa 1000000, fine_ff80808177e75f8801788b67d6043faa 5000000, fine_ff80808177e75f8801788b67d6043faa 5000001) =
    (false, true, true, false) := by decide

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文
第四十九条　违反本条例规定，放养牛、羊等牲畜，放飞孔明灯的，由长岛试验区管理机构责令改正，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54ab801a01ed9ffef3cb3 := inBand 20000 200000
theorem rule_ff8081819ff54ab801a01ed9ffef3cb3 (fen : Nat) :
    fine_ff8081819ff54ab801a01ed9ffef3cb3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a01ed9ffef3cb3 19999, fine_ff8081819ff54ab801a01ed9ffef3cb3 20000, fine_ff8081819ff54ab801a01ed9ffef3cb3 200000, fine_ff8081819ff54ab801a01ed9ffef3cb3 200001) =
    (false, true, true, false) := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第六十三条　违反本条例，未按照规定建设专用地震监测台网或者强震动监测设施的，由县级以上人民政府地震工作主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_4028abcc61277793016128422c6101af := inBand 2000000 20000000
theorem rule_4028abcc61277793016128422c6101af (fen : Nat) :
    fine_4028abcc61277793016128422c6101af fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_4028abcc61277793016128422c6101af 1999999, fine_4028abcc61277793016128422c6101af 2000000, fine_4028abcc61277793016128422c6101af 20000000, fine_4028abcc61277793016128422c6101af 20000001) =
    (false, true, true, false) := by decide

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文
第二十六条　违反本条例规定，院前医疗急救机构和相关医疗机构有下列情形之一的，由卫生健康主管部门或者有关机关责令改正；情节严重的，处一万元以上三万元以下的罚款，并对有关责任人员依法给予处分；造成他人损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）未及时处理呼叫信息、发出调度指令；
（二）未按照规定派出救护车；
（三）未按照院前医疗急救规范对患者进行转运；
（四）拒绝、推诿或者延误接诊收治患者。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181927f12760193f77b14be5eae := inBand 1000000 3000000
theorem rule_ff808181927f12760193f77b14be5eae (fen : Nat) :
    fine_ff808181927f12760193f77b14be5eae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f12760193f77b14be5eae 999999, fine_ff808181927f12760193f77b14be5eae 1000000, fine_ff808181927f12760193f77b14be5eae 3000000, fine_ff808181927f12760193f77b14be5eae 3000001) =
    (false, true, true, false) := by decide

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文
第二十一条　风景名胜区规划组织编制机关应当自规划批准之日起三十日内，向社会公布规划的主要内容，并为公众查阅提供便利。风景名胜区内的单位和个人应当遵守经批准的风景名胜区规划，服从规划管理。
期限余量 · 「自规划批准之日起三十日内」
-/
def left_4028abcc612777930161288d0b40436e := remaining .day 30
theorem rule_4028abcc612777930161288d0b40436e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d0b40436e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288d0b40436e .day 29, left_4028abcc612777930161288d0b40436e .day 30, left_4028abcc612777930161288d0b40436e .day 31, left_4028abcc612777930161288d0b40436e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文
第三十八条　住所地在本省的网络食品交易第三方平台提供者，应当自取得电信业务经营许可后三十个工作日内，向省人民政府食品安全监督管理部门备案。
住所地在省外的网络食品交易第三方平台提供者，应当自在本省提供网络食品交易服务之日起三十个工作日内，将其实际运营机构名称、地址、负责人、联系方式等相关信息，向省人民政府食品安全监督管理部门备案。
网络食品交易第三方平台提供者在本省设立的分支机构，应当自设立后三十个工作日内，将其机构名称、地址、负责人、联系方式等相关信息，向所在地的县级人民政府食品安全监督管理部门备案。
通过自建网站交易的食品生产经营者，应当自取得电信业务经营许可后三十个工作日内，向所在地的县级人民政府食品安全监督管理部门备案。
期限余量 · 「自在本省提供网络食品交易服务之日起三十个工作日内」
-/
def left_ff8081818c24da9e018caf405c27259a := remaining .workday 30
theorem rule_ff8081818c24da9e018caf405c27259a (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018caf405c27259a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081818c24da9e018caf405c27259a .workday 29, left_ff8081818c24da9e018caf405c27259a .workday 30, left_ff8081818c24da9e018caf405c27259a .workday 31, left_ff8081818c24da9e018caf405c27259a .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文
第二十五条　小餐饮登记证应当载明小餐饮名称、经营者姓名、登记证编号、经营地址、经营范围等内容。
小餐饮登记内容发生变化的，应当自变化之日起十日内向原登记机关申请办理变更手续，登记机关应当在十日内办结。
期限余量 · 「自变化之日起十日内」
-/
def left_4028abcc6127779301612873c77f31bb := remaining .day 10
theorem rule_4028abcc6127779301612873c77f31bb (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612873c77f31bb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612873c77f31bb .day 9, left_4028abcc6127779301612873c77f31bb .day 10, left_4028abcc6127779301612873c77f31bb .day 11, left_4028abcc6127779301612873c77f31bb .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文
第二十六条　高新区内企业认为其合法权益受到行政行为侵害的，可以向高新区管理机构投诉。高新区管理机构对其职责范围内的投诉事项，应当自接到投诉之日起十个工作日内处理；对不属于其职责范围内的事项，应当自接到投诉之日起五个工作日内移送有关部门处理，并书面告知投诉人。有关部门接到投诉后，应当在法定期限内依法进行处理。
期限余量 · 「自接到投诉之日起五个工作日内」
-/
def left_4028abcc61277793016127d982c1186a := remaining .workday 5
theorem rule_4028abcc61277793016127d982c1186a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d982c1186a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127d982c1186a .workday 4, left_4028abcc61277793016127d982c1186a .workday 5, left_4028abcc61277793016127d982c1186a .workday 6, left_4028abcc61277793016127d982c1186a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文
第四十五条　违反本条例第二十条第一至五项规定的，由黄河河道主管机关责令其停止违法行为，采取补救措施，并可处以一千元以上五万元以下的罚款。
违反本条例第二十条第六项规定的，由生态环境主管部门依照环境保护法律、法规的规定处理。
罚款区间 · 「一千元以上五万元以下的罚款」
-/
def fine_ff808181907350630190c3defd9a321b := inBand 100000 5000000
theorem rule_ff808181907350630190c3defd9a321b (fen : Nat) :
    fine_ff808181907350630190c3defd9a321b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (fine_ff808181907350630190c3defd9a321b 99999, fine_ff808181907350630190c3defd9a321b 100000, fine_ff808181907350630190c3defd9a321b 5000000, fine_ff808181907350630190c3defd9a321b 5000001) =
    (false, true, true, false) := by decide

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文
第四十八条　违反本条例规定，有下列行为之一的，由县（市、区）人民政府文物主管部门或者其他有关部门责令改正；情节严重的，对个人处一千元以上五千元以下的罚款，对单位处一万元以上五万元以下的罚款：
（一）在齐长城上养殖的；
（二）在齐长城上攀岩、野营、野炊的；
（三）挪动、损毁、刻划、涂污齐长城保护标识或者保护设施的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818364d9030183ea13c3580fd3 := inBand 1000000 5000000
theorem rule_ff8081818364d9030183ea13c3580fd3 (fen : Nat) :
    fine_ff8081818364d9030183ea13c3580fd3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818364d9030183ea13c3580fd3 999999, fine_ff8081818364d9030183ea13c3580fd3 1000000, fine_ff8081818364d9030183ea13c3580fd3 5000000, fine_ff8081818364d9030183ea13c3580fd3 5000001) =
    (false, true, true, false) := by decide

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文
第三十四条　违反本条例规定，在泰山风景名胜区内捡拾带离山石的，由泰山风景名胜区管理机构责令改正；拒不改正的，处五百元以上二千元以下的罚款；情节严重的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80808175265dd40176b84db3e03d3e := inBand 200000 2000000
theorem rule_ff80808175265dd40176b84db3e03d3e (fen : Nat) :
    fine_ff80808175265dd40176b84db3e03d3e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808175265dd40176b84db3e03d3e 199999, fine_ff80808175265dd40176b84db3e03d3e 200000, fine_ff80808175265dd40176b84db3e03d3e 2000000, fine_ff80808175265dd40176b84db3e03d3e 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
