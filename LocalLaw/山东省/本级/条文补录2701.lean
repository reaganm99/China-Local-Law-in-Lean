import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十八条（节选）　自贸试验区应当采取措施，促进与日本、韩国现代服务业集聚发展，
明示途径核对
-/
def check_4568229a5cfb_48 : Rule := ⟨"自贸试验区", .means, "采取", "措施", "促进与日本、韩国现代服务业集聚发展"⟩
theorem rule_4568229a5cfb_48 (e : Evidence) :
    review check_4568229a5cfb_48 e = .met ↔ fulfilled check_4568229a5cfb_48 e :=
  met_iff check_4568229a5cfb_48 e
example : tests check_4568229a5cfb_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十八条（节选）　设区的市、县（市、区）人民政府应当根据城乡建设和土地利用总体规划以及本行政区域内居住的适龄儿童、少年数量和分布状况等因素，制定学校设置规划，
遵照依据核对
-/
def check_98ff8c4e68c3_18 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "城乡建设和土地利用总体规划以及本行政区域内居住的适龄儿童、少年数量和分布状况等因素", "制定学校设置规划"⟩
theorem rule_98ff8c4e68c3_18 (e : Evidence) :
    review check_98ff8c4e68c3_18 e = .met ↔ fulfilled check_98ff8c4e68c3_18 e :=
  met_iff check_98ff8c4e68c3_18 e
example : tests check_98ff8c4e68c3_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四十条（节选）　各级人民政府及教育行政部门、学校应当采取措施保障教师的合法权益。
明示途径核对
-/
def check_98ff8c4e68c3_40 : Rule := ⟨"各级人民政府及教育行政部门、学校", .means, "采取", "措施", "保障教师的合法权益"⟩
theorem rule_98ff8c4e68c3_40 (e : Evidence) :
    review check_98ff8c4e68c3_40 e = .met ↔ fulfilled check_98ff8c4e68c3_40 e :=
  met_iff check_98ff8c4e68c3_40 e
example : tests check_98ff8c4e68c3_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十一条（节选）　县级以上人民政府涉及乡镇辖区的重要规划、重大公共建设项目、重大公共政策措施等重大行政决策事项，应当按照国家和省有关规定办理。
遵照依据核对
-/
def check_4b1bbe0b176b_11 : Rule := ⟨"县级以上人民政府涉及乡镇辖区的重要规划、重大公共建设项目、重大公共政策措施等重大行政决策事项，", .source, "按照", "国家和省有关规定", "办理"⟩
theorem rule_4b1bbe0b176b_11 (e : Evidence) :
    review check_4b1bbe0b176b_11 e = .met ↔ fulfilled check_4b1bbe0b176b_11 e :=
  met_iff check_4b1bbe0b176b_11 e
example : tests check_4b1bbe0b176b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第十七条（节选）　常务委员会组成人员应当按照规定和常务委员会的统一安排，参加执法检查、视察和调查研究活动，
遵照依据核对
-/
def check_5938445851bf_17 : Rule := ⟨"常务委员会组成人员", .source, "按照", "规定和常务委员会的统一安排", "参加执法检查、视察和调查研究活动"⟩
theorem rule_5938445851bf_17 (e : Evidence) :
    review check_5938445851bf_17 e = .met ↔ fulfilled check_5938445851bf_17 e :=
  met_iff check_5938445851bf_17 e
example : tests check_5938445851bf_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、法学会、残疾人联合会、工商业联合会和消费者协会等团体应当按照各自职责，参与公共法律服务体系建设，
遵照依据核对
-/
def check_ff516fa19743_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、法学会、残疾人联合会、工商业联合会和消费者协会等团体", .source, "按照", "各自职责", "参与公共法律服务体系建设"⟩
theorem rule_ff516fa19743_7 (e : Evidence) :
    review check_ff516fa19743_7 e = .met ↔ fulfilled check_ff516fa19743_7 e :=
  met_iff check_ff516fa19743_7 e
example : tests check_ff516fa19743_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十九条（节选）　法律顾问应当按照有关规定无偿为本村、居治理提供法律意见，为村民和居民提供法律咨询，
遵照依据核对
-/
def check_ff516fa19743_19 : Rule := ⟨"法律顾问", .source, "按照", "有关规定无偿为本村、居治理提供法律意见", "为村民和居民提供法律咨询"⟩
theorem rule_ff516fa19743_19 (e : Evidence) :
    review check_ff516fa19743_19 e = .met ↔ fulfilled check_ff516fa19743_19 e :=
  met_iff check_ff516fa19743_19 e
example : tests check_ff516fa19743_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第三条（节选）　养老服务是社会公共服务体系的重要组成部分，养老服务发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_04240c5e77a3_3 : Rule := ⟨"养老服务是社会公共服务体系的重要组成部分，养老服务发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_04240c5e77a3_3 (e : Evidence) :
    review check_04240c5e77a3_3 e = .met ↔ fulfilled check_04240c5e77a3_3 e :=
  met_iff check_04240c5e77a3_3 e
example : tests check_04240c5e77a3_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十三条（节选）　通过技术承包、技术转让等形式推广应用农业新技术，应当依照国家有关技术合同管理的法律、法规办理。
遵照依据核对
-/
def check_207bebde888f_23 : Rule := ⟨"通过技术承包、技术转让等形式推广应用农业新技术，", .source, "依照", "国家有关技术合同", "管理的法律、法规办理"⟩
theorem rule_207bebde888f_23 (e : Evidence) :
    review check_207bebde888f_23 e = .met ↔ fulfilled check_207bebde888f_23 e :=
  met_iff check_207bebde888f_23 e
example : tests check_207bebde888f_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第三十二条（节选）　计量设施应当按照国家标准安装，
遵照依据核对
-/
def check_dc4831d2befc_32 : Rule := ⟨"计量设施", .source, "按照", "国家标准", "安装"⟩
theorem rule_dc4831d2befc_32 (e : Evidence) :
    review check_dc4831d2befc_32 e = .met ↔ fulfilled check_dc4831d2befc_32 e :=
  met_iff check_dc4831d2befc_32 e
example : tests check_dc4831d2befc_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十一条（节选）　成员资格终止的，农民专业合作社应当按照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额，
遵照依据核对
-/
def check_902dd3cdc014_21 : Rule := ⟨"成员资格终止的，农民专业合作社", .source, "按照", "章程规定的方式和期限", "退还记载在该成员账户内的出资额和公积金份额"⟩
theorem rule_902dd3cdc014_21 (e : Evidence) :
    review check_902dd3cdc014_21 e = .met ↔ fulfilled check_902dd3cdc014_21 e :=
  met_iff check_902dd3cdc014_21 e
example : tests check_902dd3cdc014_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二十条（节选）　用人单位与劳动者应当按照劳动合同的约定，全面履行各自的义务；
遵照依据核对
-/
def check_7912c8cb29ce_20 : Rule := ⟨"用人单位与劳动者", .source, "按照", "劳动合同的约定", "全面履行各自的义务"⟩
theorem rule_7912c8cb29ce_20 (e : Evidence) :
    review check_7912c8cb29ce_20 e = .met ↔ fulfilled check_7912c8cb29ce_20 e :=
  met_iff check_7912c8cb29ce_20 e
example : tests check_7912c8cb29ce_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第十二条（节选）　南四湖流域从事船舶修造、拆解等作业的单位，应当采取预防措施，防止油类、油性混合物和其他废弃物污染水体。
明示途径核对
-/
def check_00050e7e710a_12 : Rule := ⟨"南四湖流域从事船舶修造、拆解等作业的单位，", .means, "采取", "预防措施", "防止油类、油性混合物和其他废弃物污染水体"⟩
theorem rule_00050e7e710a_12 (e : Evidence) :
    review check_00050e7e710a_12 e = .met ↔ fulfilled check_00050e7e710a_12 e :=
  met_iff check_00050e7e710a_12 e
example : tests check_00050e7e710a_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十四条（节选）　历史建筑的合理利用应当与其历史价值、内部结构相适应，
适应关系核对
-/
def check_0e7762a63ea7_44 : Rule := ⟨"历史建筑的合理利用", .relation, "与", "其历史价值、内部结构", "相适应"⟩
theorem rule_0e7762a63ea7_44 (e : Evidence) :
    review check_0e7762a63ea7_44 e = .met ↔ fulfilled check_0e7762a63ea7_44 e :=
  met_iff check_0e7762a63ea7_44 e
example : tests check_0e7762a63ea7_44 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十三条（节选）　台儿庄古城功能配套区建筑的体量、高度、色彩以及形式应当与台儿庄古城核心区风貌相一致，
一致关系核对
-/
def check_8da92f8a6530_13 : Rule := ⟨"台儿庄古城功能配套区建筑的体量、高度、色彩以及形式", .relation, "与", "台儿庄古城核心区风貌", "相一致"⟩
theorem rule_8da92f8a6530_13 (e : Evidence) :
    review check_8da92f8a6530_13 e = .met ↔ fulfilled check_8da92f8a6530_13 e :=
  met_iff check_8da92f8a6530_13 e
example : tests check_8da92f8a6530_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十二条（节选）　台湾同胞投资企业协会应当依照法律、法规和协会章程开展活动，
遵照依据核对
-/
def check_78a160f67446_22 : Rule := ⟨"台湾同胞投资企业协会", .source, "依照", "法律、法规和协会章程", "开展活动"⟩
theorem rule_78a160f67446_22 (e : Evidence) :
    review check_78a160f67446_22 e = .met ↔ fulfilled check_78a160f67446_22 e :=
  met_iff check_78a160f67446_22 e
example : tests check_78a160f67446_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_3bab600ae07f_4 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_3bab600ae07f_4 (e : Evidence) :
    review check_3bab600ae07f_4 e = .met ↔ fulfilled check_3bab600ae07f_4 e :=
  met_iff check_3bab600ae07f_4 e
example : tests check_3bab600ae07f_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第五条（节选）　应当依照法定的权限和程序，从国家整体利益出发，
遵照依据核对
-/
def check_0a3ad8d73c99_5 : Rule := ⟨"", .source, "依照", "法定的权限和程序", "从国家整体利益出发"⟩
theorem rule_0a3ad8d73c99_5 (e : Evidence) :
    review check_0a3ad8d73c99_5 e = .met ↔ fulfilled check_0a3ad8d73c99_5 e :=
  met_iff check_0a3ad8d73c99_5 e
example : tests check_0a3ad8d73c99_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第六条（节选）　县级以上人民政府、省人民政府有关部门应当按照国家和省有关规定，对在促进大数据发展中做出突出贡献的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_039a7bf182e0_6 : Rule := ⟨"县级以上人民政府、省人民政府有关部门", .source, "按照", "国家和省有关规定", "对在促进大数据发展中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_039a7bf182e0_6 (e : Evidence) :
    review check_039a7bf182e0_6 e = .met ↔ fulfilled check_039a7bf182e0_6 e :=
  met_iff check_039a7bf182e0_6 e
example : tests check_039a7bf182e0_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十条（节选）　对不经过排气筒集中排放的大气污染物，排污单位应当采取密闭、封闭、集中收集、吸附、分解等处理措施，严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_3a96df763123_30 : Rule := ⟨"对不经过排气筒集中排放的大气污染物，排污单位", .means, "采取", "密闭、封闭、集中收集、吸附、分解等处理措施", "严格控制生产过程以及内部物料堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_3a96df763123_30 (e : Evidence) :
    review check_3a96df763123_30 e = .met ↔ fulfilled check_3a96df763123_30 e :=
  met_iff check_3a96df763123_30 e
example : tests check_3a96df763123_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十八条（节选）　幼儿园应当依照法律、法规和章程，建立相应的组织机构与管理体制，
遵照依据核对
-/
def check_1aa457435d95_28 : Rule := ⟨"幼儿园", .source, "依照", "法律、法规和章程", "建立相应的组织机构与管理体制"⟩
theorem rule_1aa457435d95_28 (e : Evidence) :
    review check_1aa457435d95_28 e = .met ↔ fulfilled check_1aa457435d95_28 e :=
  met_iff check_1aa457435d95_28 e
example : tests check_1aa457435d95_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十五条（节选）　在普惠性学前教育资源充足的区域，公办幼儿园和普惠性民办幼儿园应当按照划定的服务范围，就近接收学龄前儿童入园。
遵照依据核对
-/
def check_1aa457435d95_35 : Rule := ⟨"在普惠性学前教育资源充足的区域，公办幼儿园和普惠性民办幼儿园", .source, "按照", "划定的服务范围", "就近接收学龄前儿童入园"⟩
theorem rule_1aa457435d95_35 (e : Evidence) :
    review check_1aa457435d95_35 e = .met ↔ fulfilled check_1aa457435d95_35 e :=
  met_iff check_1aa457435d95_35 e
example : tests check_1aa457435d95_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第七条（节选）　共产主义青年团、妇女联合会、残疾人联合会等团体和其他组织应当结合自身职责，组织开展学生体质健康促进活动。
结合情形核对
-/
def check_a63d5fe1ef8c_7 : Rule := ⟨"共产主义青年团、妇女联合会、残疾人联合会等团体和其他组织", .circumstance, "结合", "自身职责", "组织开展学生体质健康促进活动"⟩
theorem rule_a63d5fe1ef8c_7 (e : Evidence) :
    review check_a63d5fe1ef8c_7 e = .met ↔ fulfilled check_a63d5fe1ef8c_7 e :=
  met_iff check_a63d5fe1ef8c_7 e
example : tests check_a63d5fe1ef8c_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第十一条（节选）　学校应当根据不同年龄、性别学生的身心特点、体质状况开展体育教学活动；
遵照依据核对
-/
def check_a63d5fe1ef8c_11 : Rule := ⟨"学校", .source, "根据", "不同年龄、性别学生的身心特点、体质状况", "开展体育教学活动"⟩
theorem rule_a63d5fe1ef8c_11 (e : Evidence) :
    review check_a63d5fe1ef8c_11 e = .met ↔ fulfilled check_a63d5fe1ef8c_11 e :=
  met_iff check_a63d5fe1ef8c_11 e
example : tests check_a63d5fe1ef8c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第十九条（节选）　学生应当按照规定完成体育课程学习任务，积极参加课外体育活动和体育竞赛，
遵照依据核对
-/
def check_a63d5fe1ef8c_19 : Rule := ⟨"学生", .source, "按照", "规定完成体育课程学习任务", "积极参加课外体育活动和体育竞赛"⟩
theorem rule_a63d5fe1ef8c_19 (e : Evidence) :
    review check_a63d5fe1ef8c_19 e = .met ↔ fulfilled check_a63d5fe1ef8c_19 e :=
  met_iff check_a63d5fe1ef8c_19 e
example : tests check_a63d5fe1ef8c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十五条（节选）　以宗教活动场所为主要游览内容的景区的规划建设，应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_7c497a7af6eb_25 : Rule := ⟨"以宗教活动场所为主要游览内容的景区的规划建设，", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_7c497a7af6eb_25 (e : Evidence) :
    review check_7c497a7af6eb_25 e = .met ↔ fulfilled check_7c497a7af6eb_25 e :=
  met_iff check_7c497a7af6eb_25 e
example : tests check_7c497a7af6eb_25 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十七条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_23bea56af515_57 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_23bea56af515_57 (e : Evidence) :
    review check_23bea56af515_57 e = .met ↔ fulfilled check_23bea56af515_57 e :=
  met_iff check_23bea56af515_57 e
example : tests check_23bea56af515_57 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十三条（节选）　广播、电视、报刊、网络、移动通信等大众传播媒介，应当采取多种形式，免费刊播公益广告、开办专题栏目，
明示途径核对
-/
def check_e6aa27b1e2a6_43 : Rule := ⟨"广播、电视、报刊、网络、移动通信等大众传播媒介，", .means, "采取", "多种形式", "免费刊播公益广告、开办专题栏目"⟩
theorem rule_e6aa27b1e2a6_43 (e : Evidence) :
    review check_e6aa27b1e2a6_43 e = .met ↔ fulfilled check_e6aa27b1e2a6_43 e :=
  met_iff check_e6aa27b1e2a6_43 e
example : tests check_e6aa27b1e2a6_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十五条（节选）　依法征收归侨、侨眷、华侨的私有房屋，应当依照法律、法规给予补偿和安置。
遵照依据核对
-/
def check_91da483a32ec_15 : Rule := ⟨"依法征收归侨、侨眷、华侨的私有房屋，", .source, "依照", "法律、法规", "给予补偿和安置"⟩
theorem rule_91da483a32ec_15 (e : Evidence) :
    review check_91da483a32ec_15 e = .met ↔ fulfilled check_91da483a32ec_15 e :=
  met_iff check_91da483a32ec_15 e
example : tests check_91da483a32ec_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十五条（节选）　县（市、区）人民政府文物行政部门应当按照国家有关规定处理。
遵照依据核对
-/
def check_bf4fbe9dcf81_35 : Rule := ⟨"县（市、区）人民政府文物行政部门", .source, "按照", "国家有关规定", "处理"⟩
theorem rule_bf4fbe9dcf81_35 (e : Evidence) :
    review check_bf4fbe9dcf81_35 e = .met ↔ fulfilled check_bf4fbe9dcf81_35 e :=
  met_iff check_bf4fbe9dcf81_35 e
example : tests check_bf4fbe9dcf81_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十七条（节选）　档案馆应当依照档案法和档案法实施办法的规定，分期分批向社会开放档案，
遵照依据核对
-/
def check_053f8eff7652_27 : Rule := ⟨"档案馆", .source, "依照", "档案法和档案法实施办法的规定", "分期分批向社会开放档案"⟩
theorem rule_053f8eff7652_27 (e : Evidence) :
    review check_053f8eff7652_27 e = .met ↔ fulfilled check_053f8eff7652_27 e :=
  met_iff check_053f8eff7652_27 e
example : tests check_053f8eff7652_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五十九条（节选）　县级以上人民政府教育、民政、卫生健康等部门应当按照各自职责，对残疾人康复机构进行指导、监督和管理，
遵照依据核对
-/
def check_3fb46c567450_59 : Rule := ⟨"县级以上人民政府教育、民政、卫生健康等部门", .source, "按照", "各自职责", "对残疾人康复机构进行指导、监督和管理"⟩
theorem rule_3fb46c567450_59 (e : Evidence) :
    review check_3fb46c567450_59 e = .met ↔ fulfilled check_3fb46c567450_59 e :=
  met_iff check_3fb46c567450_59 e
example : tests check_3fb46c567450_59 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十一条（节选）　国家机关既有办公建筑和既有大型公共建筑，应当按照标准安装用能分项计量装置和节能监测系统。
遵照依据核对
-/
def check_0962f592862f_31 : Rule := ⟨"国家机关既有办公建筑和既有大型公共建筑，", .source, "按照", "标准", "安装用能分项计量装置和节能监测系统"⟩
theorem rule_0962f592862f_31 (e : Evidence) :
    review check_0962f592862f_31 e = .met ↔ fulfilled check_0962f592862f_31 e :=
  met_iff check_0962f592862f_31 e
example : tests check_0962f592862f_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第十二条（节选）　水土保持规划应当与国土空间规划、水资源规划、生态环境保护规划等相协调。
协调关系核对
-/
def check_30cb59a90895_12 : Rule := ⟨"水土保持规划", .relation, "与", "国土空间规划、水资源规划、生态环境保护规划等", "相协调"⟩
theorem rule_30cb59a90895_12 (e : Evidence) :
    review check_30cb59a90895_12 e = .met ↔ fulfilled check_30cb59a90895_12 e :=
  met_iff check_30cb59a90895_12 e
example : tests check_30cb59a90895_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十条（节选）　编制国民经济和社会发展规划、国土空间总体规划以及制定重大产业政策，应当与水资源条件和防洪要求相适应，
适应关系核对
-/
def check_c2914e3a6f34_10 : Rule := ⟨"编制国民经济和社会发展规划、国土空间总体规划以及制定重大产业政策，", .relation, "与", "水资源条件和防洪要求", "相适应"⟩
theorem rule_c2914e3a6f34_10 (e : Evidence) :
    review check_c2914e3a6f34_10 e = .met ↔ fulfilled check_c2914e3a6f34_10 e :=
  met_iff check_c2914e3a6f34_10 e
example : tests check_c2914e3a6f34_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第七条（节选）　车辆生产、物流等行业协会应当依照法律、法规和章程，建立健全行业服务评价体系，
遵照依据核对
-/
def check_766ff4c17d8e_7 : Rule := ⟨"车辆生产、物流等行业协会", .source, "依照", "法律、法规和章程", "建立健全行业服务评价体系"⟩
theorem rule_766ff4c17d8e_7 (e : Evidence) :
    review check_766ff4c17d8e_7 e = .met ↔ fulfilled check_766ff4c17d8e_7 e :=
  met_iff check_766ff4c17d8e_7 e
example : tests check_766ff4c17d8e_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十二条（节选）　新建、改建公路和公路大中修时应当按照有关规划，将公路超限检测站、超限检测技术监控设施作为公路附属设施一并列入工程预算，
遵照依据核对
-/
def check_766ff4c17d8e_32 : Rule := ⟨"新建、改建公路和公路大中修时", .source, "按照", "有关规划", "将公路超限检测站、超限检测技术监控设施作为公路附属设施一并列入工程预算"⟩
theorem rule_766ff4c17d8e_32 (e : Evidence) :
    review check_766ff4c17d8e_32 e = .met ↔ fulfilled check_766ff4c17d8e_32 e :=
  met_iff check_766ff4c17d8e_32 e
example : tests check_766ff4c17d8e_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第五条（节选）　法治宣传教育应当与道德教育相结合。
结合关系核对
-/
def check_4a81bc7ce7e2_5 : Rule := ⟨"法治宣传教育", .relation, "与", "道德教育", "相结合"⟩
theorem rule_4a81bc7ce7e2_5 (e : Evidence) :
    review check_4a81bc7ce7e2_5 e = .met ↔ fulfilled check_4a81bc7ce7e2_5 e :=
  met_iff check_4a81bc7ce7e2_5 e
example : tests check_4a81bc7ce7e2_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十一条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体应当根据工作特点开展法治宣传教育活动，
遵照依据核对
-/
def check_4a81bc7ce7e2_21 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体", .source, "根据", "工作特点", "开展法治宣传教育活动"⟩
theorem rule_4a81bc7ce7e2_21 (e : Evidence) :
    review check_4a81bc7ce7e2_21 e = .met ↔ fulfilled check_4a81bc7ce7e2_21 e :=
  met_iff check_4a81bc7ce7e2_21 e
example : tests check_4a81bc7ce7e2_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十条（节选）　县级以上人民政府农业农村、林业、渔业等部门，应当采取措施，加强对湖泊野生动植物的保护。
明示途径核对
-/
def check_b88a6d440bb4_20 : Rule := ⟨"县级以上人民政府农业农村、林业、渔业等部门，", .means, "采取", "措施", "加强对湖泊野生动植物的保护"⟩
theorem rule_b88a6d440bb4_20 (e : Evidence) :
    review check_b88a6d440bb4_20 e = .met ↔ fulfilled check_b88a6d440bb4_20 e :=
  met_iff check_b88a6d440bb4_20 e
example : tests check_b88a6d440bb4_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第三十二条（节选）　在一般湿地范围内从事农业、渔业、畜牧、旅游、航运等利用活动，应当根据湿地资源承载能力，合理控制利用规模，
遵照依据核对
-/
def check_e416b85a7b66_32 : Rule := ⟨"在一般湿地范围内从事农业、渔业、畜牧、旅游、航运等利用活动，", .source, "根据", "湿地资源承载能力", "合理控制利用规模"⟩
theorem rule_e416b85a7b66_32 (e : Evidence) :
    review check_e416b85a7b66_32 e = .met ↔ fulfilled check_e416b85a7b66_32 e :=
  met_iff check_e416b85a7b66_32 e
example : tests check_e416b85a7b66_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第三十七条（节选）　业主应当按照垃圾分类收集的有关规定倾倒垃圾。
遵照依据核对
-/
def check_4a45af942e52_37 : Rule := ⟨"业主", .source, "按照", "垃圾分类", "收集的有关规定倾倒垃圾"⟩
theorem rule_4a45af942e52_37 (e : Evidence) :
    review check_4a45af942e52_37 e = .met ↔ fulfilled check_4a45af942e52_37 e :=
  met_iff check_4a45af942e52_37 e
example : tests check_4a45af942e52_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十五条（节选）　人民法院应当根据国家有关知识产权案件跨区域审理等规定，采用繁简分流等方式，
遵照依据核对
-/
def check_b7e696fad17c_25 : Rule := ⟨"人民法院", .source, "根据", "国家有关知识产权案件跨区域审理等规定", "采用繁简分流等方式"⟩
theorem rule_b7e696fad17c_25 (e : Evidence) :
    review check_b7e696fad17c_25 e = .met ↔ fulfilled check_b7e696fad17c_25 e :=
  met_iff check_b7e696fad17c_25 e
example : tests check_b7e696fad17c_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十三条（节选）　因管道运行和管道保护，影响土地使用的，管道企业还应当按照管道建设时土地的用途，综合考虑土地使用功能受影响的程度等因素，
遵照依据核对
-/
def check_f8adb0b432aa_13 : Rule := ⟨"因管道运行和管道保护，影响土地使用的，管道企业还", .source, "按照", "管道建设时土地的用途", "综合考虑土地使用功能受影响的程度等因素"⟩
theorem rule_f8adb0b432aa_13 (e : Evidence) :
    review check_f8adb0b432aa_13 e = .met ↔ fulfilled check_f8adb0b432aa_13 e :=
  met_iff check_f8adb0b432aa_13 e
example : tests check_f8adb0b432aa_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十一条（节选）　县级以上社会科学界联合会应当通过数字化、信息化等技术手段，建设信息化、网络化社会科学普及平台，
明示途径核对
-/
def check_43925676c8d7_31 : Rule := ⟨"县级以上社会科学界联合会", .means, "通过", "数字化、信息化等技术手段", "建设信息化、网络化社会科学普及平台"⟩
theorem rule_43925676c8d7_31 (e : Evidence) :
    review check_43925676c8d7_31 e = .met ↔ fulfilled check_43925676c8d7_31 e :=
  met_iff check_43925676c8d7_31 e
example : tests check_43925676c8d7_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第二条（节选）　凡在本省行政区域内的国家机关、社会团体、企业事业组织和城乡个体工商户等统计调查对象，都必须依照统计法和统计制度规定，如实提供统计资料和有关资料，
遵照依据核对
-/
def check_4a8782d81a4a_2 : Rule := ⟨"凡在本省行政区域内的国家机关、社会团体、企业事业组织和城乡个体工商户等统计调查对象，都", .source, "依照", "统计法和统计制度规定", "如实提供统计资料和有关资料"⟩
theorem rule_4a8782d81a4a_2 (e : Evidence) :
    review check_4a8782d81a4a_2 e = .met ↔ fulfilled check_4a8782d81a4a_2 e :=
  met_iff check_4a8782d81a4a_2 e
example : tests check_4a8782d81a4a_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第四十条（节选）　县级以上人民政府发展改革、工业和信息化、农业农村、商务、市场监督管理等部门和邮政管理机构应当依照法律、法规和国家有关标准，强化商品过度包装治理，
遵照依据核对
-/
def check_74e2876335f4_40 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、农业农村、商务、市场监督管理等部门和邮政管理机构", .source, "依照", "法律、法规和国家有关标准", "强化商品过度包装治理"⟩
theorem rule_74e2876335f4_40 (e : Evidence) :
    review check_74e2876335f4_40 e = .met ↔ fulfilled check_74e2876335f4_40 e :=
  met_iff check_74e2876335f4_40 e
example : tests check_74e2876335f4_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十五条（节选）　各级人民政府和有关部门、基层群众性自治组织应当根据经济社会发展、人均收入增长、物价水平以及老年人的实际需要等情况，适时提高老年人所享受的社会保障和社会服务水平。
遵照依据核对
-/
def check_e3e16226b9ab_25 : Rule := ⟨"各级人民政府和有关部门、基层群众性自治组织", .source, "根据", "经济社会发展、人均收入增长、物价水平以及老年人的实际需要等情况", "适时提高老年人所享受的社会保障和社会服务水平"⟩
theorem rule_e3e16226b9ab_25 (e : Evidence) :
    review check_e3e16226b9ab_25 e = .met ↔ fulfilled check_e3e16226b9ab_25 e :=
  met_iff check_e3e16226b9ab_25 e
example : tests check_e3e16226b9ab_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十九条（节选）　城市道路、车站、机场、公交站点、商场、居民小区以及其他公共建筑和场所，应当按照国家规定标准建设无障碍设施，
遵照依据核对
-/
def check_e3e16226b9ab_49 : Rule := ⟨"城市道路、车站、机场、公交站点、商场、居民小区以及其他公共建筑和场所，", .source, "按照", "国家规定标准", "建设无障碍设施"⟩
theorem rule_e3e16226b9ab_49 (e : Evidence) :
    review check_e3e16226b9ab_49 e = .met ↔ fulfilled check_e3e16226b9ab_49 e :=
  met_iff check_e3e16226b9ab_49 e
example : tests check_e3e16226b9ab_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第九条（节选）　县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体，应当通过多种形式宣传老年教育，
明示途径核对
-/
def check_eee2441a15a0_9 : Rule := ⟨"县级以上人民政府有关部门以及广播、电视、报刊、互联网等媒体，", .means, "通过", "多种形式", "宣传老年教育"⟩
theorem rule_eee2441a15a0_9 (e : Evidence) :
    review check_eee2441a15a0_9 e = .met ↔ fulfilled check_eee2441a15a0_9 e :=
  met_iff check_eee2441a15a0_9 e
example : tests check_eee2441a15a0_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十一条（节选）　县级以上人民政府及其有关部门、群团组织、行业组织、职业学校等应当采取措施，开展职业教育活动周相关活动。
明示途径核对
-/
def check_e10d17b81038_11 : Rule := ⟨"县级以上人民政府及其有关部门、群团组织、行业组织、职业学校等", .means, "采取", "措施", "开展职业教育活动周相关活动"⟩
theorem rule_e10d17b81038_11 (e : Evidence) :
    review check_e10d17b81038_11 e = .met ↔ fulfilled check_e10d17b81038_11 e :=
  met_iff check_e10d17b81038_11 e
example : tests check_e10d17b81038_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第四条（节选）　资源综合利用应当与保护环境、节约资源、发展经济相结合，
结合关系核对
-/
def check_6f95209abc2d_4 : Rule := ⟨"资源综合利用", .relation, "与", "保护环境、节约资源、发展经济", "相结合"⟩
theorem rule_6f95209abc2d_4 (e : Evidence) :
    review check_6f95209abc2d_4 e = .met ↔ fulfilled check_6f95209abc2d_4 e :=
  met_iff check_6f95209abc2d_4 e
example : tests check_6f95209abc2d_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十六条（节选）　在矿产资源勘探和开采中，对具有利用价值的共生和伴生矿产，应当按照法律、法规的有关规定统一规划，综合勘探、评价与开发利用。
遵照依据核对
-/
def check_6f95209abc2d_16 : Rule := ⟨"在矿产资源勘探和开采中，对具有利用价值的共生和伴生矿产，", .source, "按照", "法律、法规的有关规定统一规划", "综合勘探、评价与开发利用"⟩
theorem rule_6f95209abc2d_16 (e : Evidence) :
    review check_6f95209abc2d_16 e = .met ↔ fulfilled check_6f95209abc2d_16 e :=
  met_iff check_6f95209abc2d_16 e
example : tests check_6f95209abc2d_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十一条（节选）　通信基础设施建设应当与所在区域城乡建设风貌相协调。
协调关系核对
-/
def check_4df7a8190f50_21 : Rule := ⟨"通信基础设施建设", .relation, "与", "所在区域城乡建设风貌", "相协调"⟩
theorem rule_4df7a8190f50_21 (e : Evidence) :
    review check_4df7a8190f50_21 e = .met ↔ fulfilled check_4df7a8190f50_21 e :=
  met_iff check_4df7a8190f50_21 e
example : tests check_4df7a8190f50_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十五条（节选）　突发事件发生后，铁路运输企业应当采取调整运行区段、开辟绿色通道、增加临时站点等措施，保证及时运送应急处置所需的人员和物资。
明示途径核对
-/
def check_643007594580_55 : Rule := ⟨"突发事件发生后，铁路运输企业", .means, "采取", "调整运行区段、开辟绿色通道、增加临时站点等措施", "保证及时运送应急处置所需的人员和物资"⟩
theorem rule_643007594580_55 (e : Evidence) :
    review check_643007594580_55 e = .met ↔ fulfilled check_643007594580_55 e :=
  met_iff check_643007594580_55 e
example : tests check_643007594580_55 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十四条（节选）　西海岸新区管理委员会应当依据城市总体规划和西海岸新区总体方案、发展总体规划组织编制专项规划，合理确定产业布局、开发强度和保护空间等。
遵照依据核对
-/
def check_6408202c07ad_14 : Rule := ⟨"西海岸新区管理委员会", .source, "依据", "城市总体规划和西海岸新区总体方案、发展总体规划组织编制专项规划", "合理确定产业布局、开发强度和保护空间等"⟩
theorem rule_6408202c07ad_14 (e : Evidence) :
    review check_6408202c07ad_14 e = .met ↔ fulfilled check_6408202c07ad_14 e :=
  met_iff check_6408202c07ad_14 e
example : tests check_6408202c07ad_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十九条（节选）　西海岸新区应当按照西海岸新区发展总体规划的要求，深化供给侧结构性改革，
遵照依据核对
-/
def check_6408202c07ad_19 : Rule := ⟨"西海岸新区", .source, "按照", "西海岸新区发展总体规划的要求", "深化供给侧结构性改革"⟩
theorem rule_6408202c07ad_19 (e : Evidence) :
    review check_6408202c07ad_19 e = .met ↔ fulfilled check_6408202c07ad_19 e :=
  met_iff check_6408202c07ad_19 e
example : tests check_6408202c07ad_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十一条（节选）　西海岸新区管理委员会应当根据西海岸新区发展总体规划和环境影响、资源节约、技术水平、安全生产、经济效益等因素，建立项目评价、准入、扶持和退出制度。
遵照依据核对
-/
def check_6408202c07ad_21 : Rule := ⟨"西海岸新区管理委员会", .source, "根据", "西海岸新区发展总体规划和环境影响、资源节约、技术水平、安全生产、经济效益等因素", "建立项目评价、准入、扶持和退出制度"⟩
theorem rule_6408202c07ad_21 (e : Evidence) :
    review check_6408202c07ad_21 e = .met ↔ fulfilled check_6408202c07ad_21 e :=
  met_iff check_6408202c07ad_21 e
example : tests check_6408202c07ad_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十七条（节选）　西海岸新区应当采取资助、奖励等措施，推进国家知识产权示范城市建设，
明示途径核对
-/
def check_6408202c07ad_27 : Rule := ⟨"西海岸新区", .means, "采取", "资助、奖励等措施", "推进国家知识产权示范城市建设"⟩
theorem rule_6408202c07ad_27 (e : Evidence) :
    review check_6408202c07ad_27 e = .met ↔ fulfilled check_6408202c07ad_27 e :=
  met_iff check_6408202c07ad_27 e
example : tests check_6408202c07ad_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十六条（节选）　省人民政府和泰安市、济南市人民政府应当采取措施，多渠道筹集泰山风景名胜区保护资金。
明示途径核对
-/
def check_d05e811d8f05_16 : Rule := ⟨"省人民政府和泰安市、济南市人民政府", .means, "采取", "措施", "多渠道筹集泰山风景名胜区保护资金"⟩
theorem rule_d05e811d8f05_16 (e : Evidence) :
    review check_d05e811d8f05_16 e = .met ↔ fulfilled check_d05e811d8f05_16 e :=
  met_iff check_d05e811d8f05_16 e
example : tests check_d05e811d8f05_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
