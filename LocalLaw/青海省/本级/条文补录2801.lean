import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十二条（节选）　青海湖景区所在地各级人民政府编制城乡规划及其他规划，涉及青海湖景区的，应当征求景区管理局的意见，
征求职责核对
-/
def check_ca7e241896f9_12 : Rule := ⟨"青海湖景区所在地各级人民政府编制城乡规划及其他规划，涉及青海湖景区的，", .procedure, "征求", "景区管理局的意见"⟩
theorem rule_ca7e241896f9_12 (e : Evidence) :
    review check_ca7e241896f9_12 e = .met ↔ fulfilled check_ca7e241896f9_12 e :=
  met_iff check_ca7e241896f9_12 e
example : tests check_ca7e241896f9_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第十六条（节选）　县级以上人民政府应当推进农产品加工业发展，
推进职责核对
-/
def check_442e73224606_16 : Rule := ⟨"县级以上人民政府", .promotion, "推进", "农产品加工业发展"⟩
theorem rule_442e73224606_16 (e : Evidence) :
    review check_442e73224606_16 e = .met ↔ fulfilled check_442e73224606_16 e :=
  met_iff check_442e73224606_16 e
example : tests check_442e73224606_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第五条（节选）　会议应当邀请部分省人大代表参加，
邀请职责核对
-/
def check_534bc7be58d3_5 : Rule := ⟨"会议", .procedure, "邀请", "部分省人大代表参加"⟩
theorem rule_534bc7be58d3_5 (e : Evidence) :
    review check_534bc7be58d3_5 e = .met ↔ fulfilled check_534bc7be58d3_5 e :=
  met_iff check_534bc7be58d3_5 e
example : tests check_534bc7be58d3_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十六条（节选）　法制委员会审议地方性法规案时，应当邀请有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_e847b4816944_36 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关专门委员会的成员列席会议"⟩
theorem rule_e847b4816944_36 (e : Evidence) :
    review check_e847b4816944_36 e = .met ↔ fulfilled check_e847b4816944_36 e :=
  met_iff check_e847b4816944_36 e
example : tests check_e847b4816944_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十四条（节选）　报请机关应当派人到会听取意见，
派员职责核对
-/
def check_e847b4816944_54 : Rule := ⟨"报请机关", .delegation, "派人", "到会听取意见"⟩
theorem rule_e847b4816944_54 (e : Evidence) :
    review check_e847b4816944_54 e = .met ↔ fulfilled check_e847b4816944_54 e :=
  met_iff check_e847b4816944_54 e
example : tests check_e847b4816944_54 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十五条（节选）　省人民代表大会财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加，
邀请职责核对
-/
def check_b84ce2eb02a2_35 : Rule := ⟨"省人民代表大会财政经济委员会进行初步审查时，", .procedure, "邀请", "省人民代表大会代表参加"⟩
theorem rule_b84ce2eb02a2_35 (e : Evidence) :
    review check_b84ce2eb02a2_35 e = .met ↔ fulfilled check_b84ce2eb02a2_35 e :=
  met_iff check_b84ce2eb02a2_35 e
example : tests check_b84ce2eb02a2_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十五条（节选）　职工董事、职工监事应当听取职工的意见和建议，
听取职责核对
-/
def check_33061315807e_35 : Rule := ⟨"职工董事、职工监事", .procedure, "听取", "职工的意见和建议"⟩
theorem rule_33061315807e_35 (e : Evidence) :
    review check_33061315807e_35 e = .met ↔ fulfilled check_33061315807e_35 e :=
  met_iff check_33061315807e_35 e
example : tests check_33061315807e_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第八条（节选）　各级人民政府和有关部门、新闻媒体应当加强促进中小企业发展的法律法规、政策措施、工作成效等方面的宣传工作，
加强工作力度核对
-/
def check_a8c0584e3717_8 : Rule := ⟨"各级人民政府和有关部门、新闻媒体", .strengthen, "加强", "促进中小企业发展的法律法规、政策措施、工作成效等方面的宣传工作"⟩
theorem rule_a8c0584e3717_8 (e : Evidence) :
    review check_a8c0584e3717_8 e = .met ↔ fulfilled check_a8c0584e3717_8 e :=
  met_iff check_a8c0584e3717_8 e
example : tests check_a8c0584e3717_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第七条（节选）　在建公路所在地建设单位、施工单位应当配合交通运输主管部门及其所属的交通运输综合行政执法机构的工作。
配合职责核对
-/
def check_15f3f914075c_7 : Rule := ⟨"在建公路所在地建设单位、施工单位", .assistance, "配合", "交通运输主管部门及其所属的交通运输综合行政执法机构的工作"⟩
theorem rule_15f3f914075c_7 (e : Evidence) :
    review check_15f3f914075c_7 e = .met ↔ fulfilled check_15f3f914075c_7 e :=
  met_iff check_15f3f914075c_7 e
example : tests check_15f3f914075c_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十四条（节选）　可可西里自然遗产地的州、县人民政府和自然遗产地管理机构，应当加强可可西里自然遗产地科学知识普及和宣传教育，
加强工作力度核对
-/
def check_a5cdea476cfb_24 : Rule := ⟨"可可西里自然遗产地的州、县人民政府和自然遗产地管理机构，", .strengthen, "加强", "可可西里自然遗产地科学知识普及和宣传教育"⟩
theorem rule_a5cdea476cfb_24 (e : Evidence) :
    review check_a5cdea476cfb_24 e = .met ↔ fulfilled check_a5cdea476cfb_24 e :=
  met_iff check_a5cdea476cfb_24 e
example : tests check_a5cdea476cfb_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_b29b9a103b77_30 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_b29b9a103b77_30 (e : Evidence) :
    review check_b29b9a103b77_30 e = .met ↔ fulfilled check_b29b9a103b77_30 e :=
  met_iff check_b29b9a103b77_30 e
example : tests check_b29b9a103b77_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第四十一条（节选）　县级以上人民政府应当统筹生态环境承载能力和农畜产品供给保障能力，
统筹职责核对
-/
def check_725980c6b219_41 : Rule := ⟨"县级以上人民政府", .coordination, "统筹", "生态环境承载能力和农畜产品供给保障能力"⟩
theorem rule_725980c6b219_41 (e : Evidence) :
    review check_725980c6b219_41 e = .met ↔ fulfilled check_725980c6b219_41 e :=
  met_iff check_725980c6b219_41 e
example : tests check_725980c6b219_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十一条（节选）　大气污染防治重点区域内的有关人民政府应当推进大气污染防治区域合作，
推进职责核对
-/
def check_938f4dc14bcd_11 : Rule := ⟨"大气污染防治重点区域内的有关人民政府", .promotion, "推进", "大气污染防治区域合作"⟩
theorem rule_938f4dc14bcd_11 (e : Evidence) :
    review check_938f4dc14bcd_11 e = .met ↔ fulfilled check_938f4dc14bcd_11 e :=
  met_iff check_938f4dc14bcd_11 e
example : tests check_938f4dc14bcd_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十条（节选）　被检查者应当配合产品市场监管等部门依法进行的监督抽查工作。
配合职责核对
-/
def check_21f017c20b8f_10 : Rule := ⟨"被检查者", .assistance, "配合", "产品市场监管等部门依法进行的监督抽查工作"⟩
theorem rule_21f017c20b8f_10 (e : Evidence) :
    review check_21f017c20b8f_10 e = .met ↔ fulfilled check_21f017c20b8f_10 e :=
  met_iff check_21f017c20b8f_10 e
example : tests check_21f017c20b8f_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十三条（节选）　机关、团体、部队、企事业组织的职工及家属、军人及随军家属，应当参加居住地区的居民委员会；
参加职责核对
-/
def check_2e3d8934cd13_23 : Rule := ⟨"机关、团体、部队、企事业组织的职工及家属、军人及随军家属，", .procedure, "参加", "居住地区的居民委员会"⟩
theorem rule_2e3d8934cd13_23 (e : Evidence) :
    review check_2e3d8934cd13_23 e = .met ↔ fulfilled check_2e3d8934cd13_23 e :=
  met_iff check_2e3d8934cd13_23 e
example : tests check_2e3d8934cd13_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第十二条（节选）　各级人民代表大会及其常务委员会和人民政府制定地方性法规、规章和规范性文件时，对涉及妇女权益的重大问题，应当听取妇女联合会的意见。
听取职责核对
-/
def check_dfad5a081c20_12 : Rule := ⟨"各级人民代表大会及其常务委员会和人民政府制定地方性法规、规章和规范性文件时，对涉及妇女权益的重大问题，", .procedure, "听取", "妇女联合会的意见"⟩
theorem rule_dfad5a081c20_12 (e : Evidence) :
    review check_dfad5a081c20_12 e = .met ↔ fulfilled check_dfad5a081c20_12 e :=
  met_iff check_dfad5a081c20_12 e
example : tests check_dfad5a081c20_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第十九条（节选）　县级以上地方总工会和相关产业工会应当推动平台企业、平台用工合作企业按照国家规定建立工会组织，
推动职责核对
-/
def check_caa763980188_19 : Rule := ⟨"县级以上地方总工会和相关产业工会", .promotion, "推动", "平台企业、平台用工合作企业按照国家规定建立工会组织"⟩
theorem rule_caa763980188_19 (e : Evidence) :
    review check_caa763980188_19 e = .met ↔ fulfilled check_caa763980188_19 e :=
  met_iff check_caa763980188_19 e
example : tests check_caa763980188_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十九条（节选）　工会应当加强信息化、数字化建设，
加强工作力度核对
-/
def check_caa763980188_29 : Rule := ⟨"工会", .strengthen, "加强", "信息化、数字化建设"⟩
theorem rule_caa763980188_29 (e : Evidence) :
    review check_caa763980188_29 e = .met ↔ fulfilled check_caa763980188_29 e :=
  met_iff check_caa763980188_29 e
example : tests check_caa763980188_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第四十二条（节选）　各级工会应当加强对工会经费的监督管理。
加强工作力度核对
-/
def check_caa763980188_42 : Rule := ⟨"各级工会", .strengthen, "加强", "对工会经费的监督管理"⟩
theorem rule_caa763980188_42 (e : Evidence) :
    review check_caa763980188_42 e = .met ↔ fulfilled check_caa763980188_42 e :=
  met_iff check_caa763980188_42 e
example : tests check_caa763980188_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第九条（节选）　机关、团体、企业事业单位及其他组织、村民委员会、居民委员会，应当协助卫生健康行政部门做好母婴保健工作。
协助职责核对
-/
def check_6fb228e6e27c_9 : Rule := ⟨"机关、团体、企业事业单位及其他组织、村民委员会、居民委员会，", .assistance, "协助", "卫生健康行政部门做好母婴保健工作"⟩
theorem rule_6fb228e6e27c_9 (e : Evidence) :
    review check_6fb228e6e27c_9 e = .met ↔ fulfilled check_6fb228e6e27c_9 e :=
  met_iff check_6fb228e6e27c_9 e
example : tests check_6fb228e6e27c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十八条（节选）　县级以上人民政府及其有关部门治理水土流失应当加大资金投入力度，
加强工作力度核对
-/
def check_c2d07e3a94ca_18 : Rule := ⟨"县级以上人民政府及其有关部门治理水土流失", .strengthen, "加大", "资金投入力度"⟩
theorem rule_c2d07e3a94ca_18 (e : Evidence) :
    review check_c2d07e3a94ca_18 e = .met ↔ fulfilled check_c2d07e3a94ca_18 e :=
  met_iff check_c2d07e3a94ca_18 e
example : tests check_c2d07e3a94ca_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第二十三条（节选）　县级以上河长制湖长制办公室应当加强河长制湖长制管理信息系统的建设和应用，
加强工作力度核对
-/
def check_64ca5f05315d_23 : Rule := ⟨"县级以上河长制湖长制办公室", .strengthen, "加强", "河长制湖长制管理信息系统的建设和应用"⟩
theorem rule_64ca5f05315d_23 (e : Evidence) :
    review check_64ca5f05315d_23 e = .met ↔ fulfilled check_64ca5f05315d_23 e :=
  met_iff check_64ca5f05315d_23 e
example : tests check_64ca5f05315d_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十九条（节选）　涉及枸杞产业的市、县级人民政府应当鼓励和支持开展枸杞废弃枝叶及加工废料等的综合循环利用。
鼓励支持职责核对
-/
def check_bc22e5c01edd_19 : Rule := ⟨"涉及枸杞产业的市、县级人民政府", .combined, "鼓励和支持", "开展枸杞废弃枝叶及加工废料等的综合循环利用"⟩
theorem rule_bc22e5c01edd_19 (e : Evidence) :
    review check_bc22e5c01edd_19 e = .met ↔ fulfilled check_bc22e5c01edd_19 e :=
  met_iff check_bc22e5c01edd_19 e
example : tests check_bc22e5c01edd_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第四条（节选）　县级以上人民政府及其有关部门，应当加强档案宣传教育，
加强工作力度核对
-/
def check_fe9300b3a859_4 : Rule := ⟨"县级以上人民政府及其有关部门，", .strengthen, "加强", "档案宣传教育"⟩
theorem rule_fe9300b3a859_4 (e : Evidence) :
    review check_fe9300b3a859_4 e = .met ↔ fulfilled check_fe9300b3a859_4 e :=
  met_iff check_fe9300b3a859_4 e
example : tests check_fe9300b3a859_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第七条（节选）　各级人民政府、民用航空管理部门、机场管理机构、驻场单位、机场所在地村（居）民委员会，应当加强对民用机场管理和保护法律法规以及相关知识的宣传普及工作，
加强工作力度核对
-/
def check_a87929740bc3_7 : Rule := ⟨"各级人民政府、民用航空管理部门、机场管理机构、驻场单位、机场所在地村（居）民委员会，", .strengthen, "加强", "对民用机场管理和保护法律法规以及相关知识的宣传普及工作"⟩
theorem rule_a87929740bc3_7 (e : Evidence) :
    review check_a87929740bc3_7 e = .met ↔ fulfilled check_a87929740bc3_7 e :=
  met_iff check_a87929740bc3_7 e
example : tests check_a87929740bc3_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十四条（节选）　在机场飞行区电磁环境保护区域内设置产生无线电波辐射的工业、科技、医疗设施，修建电气化铁路、高压输电线路等设施，应当征求民用航空管理部门的意见。
征求职责核对
-/
def check_a87929740bc3_44 : Rule := ⟨"在机场飞行区电磁环境保护区域内设置产生无线电波辐射的工业、科技、医疗设施，修建电气化铁路、高压输电线路等设施，", .procedure, "征求", "民用航空管理部门的意见"⟩
theorem rule_a87929740bc3_44 (e : Evidence) :
    review check_a87929740bc3_44 e = .met ↔ fulfilled check_a87929740bc3_44 e :=
  met_iff check_a87929740bc3_44 e
example : tests check_a87929740bc3_44 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第二十二条（节选）　大风、沙尘暴多发区域的各级人民政府以及林业草原、住房城乡建设、交通运输、城市管理等有关部门和单位，应当加强防护林、避风避险设施等建设，
加强工作力度核对
-/
def check_6da46b3c6fbf_22 : Rule := ⟨"大风、沙尘暴多发区域的各级人民政府以及林业草原、住房城乡建设、交通运输、城市管理等有关部门和单位，", .strengthen, "加强", "防护林、避风避险设施等建设"⟩
theorem rule_6da46b3c6fbf_22 (e : Evidence) :
    review check_6da46b3c6fbf_22 e = .met ↔ fulfilled check_6da46b3c6fbf_22 e :=
  met_iff check_6da46b3c6fbf_22 e
example : tests check_6da46b3c6fbf_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第四十二条（节选）　县级以上人民政府在气象灾害应急处置工作结束后，应当组织有关部门、单位对气象灾害造成的损失进行核查评估，
组织职责核对
-/
def check_6da46b3c6fbf_42 : Rule := ⟨"县级以上人民政府在气象灾害应急处置工作结束后，", .coordination, "组织", "有关部门、单位对气象灾害造成的损失进行核查评估"⟩
theorem rule_6da46b3c6fbf_42 (e : Evidence) :
    review check_6da46b3c6fbf_42 e = .met ↔ fulfilled check_6da46b3c6fbf_42 e :=
  met_iff check_6da46b3c6fbf_42 e
example : tests check_6da46b3c6fbf_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十一条（节选）　根据火灾扑救和应急救援的需要，有关人民政府应当组织人员、调集所需物资支援灭火、救援。
组织职责核对
-/
def check_355d2b53d59e_51 : Rule := ⟨"根据火灾扑救和应急救援的需要，有关人民政府", .coordination, "组织", "人员、调集所需物资支援灭火、救援"⟩
theorem rule_355d2b53d59e_51 (e : Evidence) :
    review check_355d2b53d59e_51 e = .met ↔ fulfilled check_355d2b53d59e_51 e :=
  met_iff check_355d2b53d59e_51 e
example : tests check_355d2b53d59e_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四十二条（节选）　对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门应当会同有关部门约谈该地区人民政府主要负责人，
会同职责核对
-/
def check_5b2da4494e73_42 : Rule := ⟨"对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门", .coordination, "会同有关部门", "约谈该地区人民政府主要负责人"⟩
theorem rule_5b2da4494e73_42 (e : Evidence) :
    review check_5b2da4494e73_42 e = .met ↔ fulfilled check_5b2da4494e73_42 e :=
  met_iff check_5b2da4494e73_42 e
example : tests check_5b2da4494e73_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十九条（节选）　企业事业单位和其他生产经营者应当配合检查，
配合职责核对
-/
def check_d11045ed66cf_19 : Rule := ⟨"企业事业单位和其他生产经营者", .assistance, "配合", "检查"⟩
theorem rule_d11045ed66cf_19 (e : Evidence) :
    review check_d11045ed66cf_19 e = .met ↔ fulfilled check_d11045ed66cf_19 e :=
  met_iff check_d11045ed66cf_19 e
example : tests check_d11045ed66cf_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三十三条（节选）　探矿权人、采矿权人应当配合县级以上人民政府自然资源主管部门和其他有关部门的监督检查，
配合职责核对
-/
def check_d11045ed66cf_33 : Rule := ⟨"探矿权人、采矿权人", .assistance, "配合", "县级以上人民政府自然资源主管部门和其他有关部门的监督检查"⟩
theorem rule_d11045ed66cf_33 (e : Evidence) :
    review check_d11045ed66cf_33 e = .met ↔ fulfilled check_d11045ed66cf_33 e :=
  met_iff check_d11045ed66cf_33 e
example : tests check_d11045ed66cf_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十九条（节选）　畜禽定点屠宰厂（场）点应当加强屠宰技术人员的个人防护，
加强工作力度核对
-/
def check_0c10d2f0eeb1_19 : Rule := ⟨"畜禽定点屠宰厂（场）点", .strengthen, "加强", "屠宰技术人员的个人防护"⟩
theorem rule_0c10d2f0eeb1_19 (e : Evidence) :
    review check_0c10d2f0eeb1_19 e = .met ↔ fulfilled check_0c10d2f0eeb1_19 e :=
  met_iff check_0c10d2f0eeb1_19 e
example : tests check_0c10d2f0eeb1_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第二十二条（节选）　县级以上人民政府农业农村、生态环境、卫生健康、应急管理、市场监管等部门，应当加强工作协调和信息通报，
加强工作力度核对
-/
def check_0c10d2f0eeb1_22 : Rule := ⟨"县级以上人民政府农业农村、生态环境、卫生健康、应急管理、市场监管等部门，", .strengthen, "加强", "工作协调和信息通报"⟩
theorem rule_0c10d2f0eeb1_22 (e : Evidence) :
    review check_0c10d2f0eeb1_22 e = .met ↔ fulfilled check_0c10d2f0eeb1_22 e :=
  met_iff check_0c10d2f0eeb1_22 e
example : tests check_0c10d2f0eeb1_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第十四条（节选）　省人民政府及其工业和信息化、自然资源等部门应当统筹盐湖资源综合利用和科学配置，
统筹职责核对
-/
def check_39a728ffefc6_14 : Rule := ⟨"省人民政府及其工业和信息化、自然资源等部门", .coordination, "统筹", "盐湖资源综合利用和科学配置"⟩
theorem rule_39a728ffefc6_14 (e : Evidence) :
    review check_39a728ffefc6_14 e = .met ↔ fulfilled check_39a728ffefc6_14 e :=
  met_iff check_39a728ffefc6_14 e
example : tests check_39a728ffefc6_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第二十一条（节选）　省人民政府发展改革、工业和信息化、市场监管等部门应当引导盐湖企业制定品牌战略规划，
引导职责核对
-/
def check_39a728ffefc6_21 : Rule := ⟨"省人民政府发展改革、工业和信息化、市场监管等部门", .promotion, "引导", "盐湖企业制定品牌战略规划"⟩
theorem rule_39a728ffefc6_21 (e : Evidence) :
    review check_39a728ffefc6_21 e = .met ↔ fulfilled check_39a728ffefc6_21 e :=
  met_iff check_39a728ffefc6_21 e
example : tests check_39a728ffefc6_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十条（节选）　勘查、开采矿产资源，应当加强矿山环境和生态环境保护，
加强工作力度核对
-/
def check_06a1ef19c08b_10 : Rule := ⟨"勘查、开采矿产资源，", .strengthen, "加强", "矿山环境和生态环境保护"⟩
theorem rule_06a1ef19c08b_10 (e : Evidence) :
    review check_06a1ef19c08b_10 e = .met ↔ fulfilled check_06a1ef19c08b_10 e :=
  met_iff check_06a1ef19c08b_10 e
example : tests check_06a1ef19c08b_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第五十二条（节选）　各级人民政府和有关部门应当加强对戒毒人员职业技能培训和就业指导，
加强工作力度核对
-/
def check_dc3f6704bba5_52 : Rule := ⟨"各级人民政府和有关部门", .strengthen, "加强", "对戒毒人员职业技能培训和就业指导"⟩
theorem rule_dc3f6704bba5_52 (e : Evidence) :
    review check_dc3f6704bba5_52 e = .met ↔ fulfilled check_dc3f6704bba5_52 e :=
  met_iff check_dc3f6704bba5_52 e
example : tests check_dc3f6704bba5_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十六条（节选）　科协应当加强对农村牧区先进适用技术的示范、普及工作，
加强工作力度核对
-/
def check_9bed4676d564_16 : Rule := ⟨"科协", .strengthen, "加强", "对农村牧区先进适用技术的示范、普及工作"⟩
theorem rule_9bed4676d564_16 (e : Evidence) :
    review check_9bed4676d564_16 e = .met ↔ fulfilled check_9bed4676d564_16 e :=
  met_iff check_9bed4676d564_16 e
example : tests check_9bed4676d564_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十八条（节选）　森林、草原等绿地管护责任人，应当强化林草的抚育管护，
加强工作力度核对
-/
def check_485e4db4bdc5_28 : Rule := ⟨"森林、草原等绿地管护责任人，", .strengthen, "强化", "林草的抚育管护"⟩
theorem rule_485e4db4bdc5_28 (e : Evidence) :
    review check_485e4db4bdc5_28 e = .met ↔ fulfilled check_485e4db4bdc5_28 e :=
  met_iff check_485e4db4bdc5_28 e
example : tests check_485e4db4bdc5_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第七条（节选）　野生动物栖息地生态环境遭受破坏的，县级以上人民政府应当组织制定实施生态修复方案，
组织职责核对
-/
def check_3080f840915f_7 : Rule := ⟨"野生动物栖息地生态环境遭受破坏的，县级以上人民政府", .coordination, "组织", "制定实施生态修复方案"⟩
theorem rule_3080f840915f_7 (e : Evidence) :
    review check_3080f840915f_7 e = .met ↔ fulfilled check_3080f840915f_7 e :=
  met_iff check_3080f840915f_7 e
example : tests check_3080f840915f_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第四十三条（节选）　设立文化生态保护区的县级以上人民政府文化和旅游主管部门应当组织编制文化生态保护区总体规划，
组织职责核对
-/
def check_5c83bb455641_43 : Rule := ⟨"设立文化生态保护区的县级以上人民政府文化和旅游主管部门", .coordination, "组织", "编制文化生态保护区总体规划"⟩
theorem rule_5c83bb455641_43 (e : Evidence) :
    review check_5c83bb455641_43 e = .met ↔ fulfilled check_5c83bb455641_43 e :=
  met_iff check_5c83bb455641_43 e
example : tests check_5c83bb455641_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第五条（节选）　各级人民政府、各部门、各单位是预算绩效管理的责任主体，应当加强预算绩效管理的组织领导，
加强工作力度核对
-/
def check_90d2ae39de53_5 : Rule := ⟨"各级人民政府、各部门、各单位是预算绩效管理的责任主体，", .strengthen, "加强", "预算绩效管理的组织领导"⟩
theorem rule_90d2ae39de53_5 (e : Evidence) :
    review check_90d2ae39de53_5 e = .met ↔ fulfilled check_90d2ae39de53_5 e :=
  met_iff check_90d2ae39de53_5 e
example : tests check_90d2ae39de53_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第二十三条（节选）　饮用水取水应当统筹安排地表水和地下水，
统筹职责核对
-/
def check_138ffd036f79_23 : Rule := ⟨"饮用水取水", .coordination, "统筹", "安排地表水和地下水"⟩
theorem rule_138ffd036f79_23 (e : Evidence) :
    review check_138ffd036f79_23 e = .met ↔ fulfilled check_138ffd036f79_23 e :=
  met_iff check_138ffd036f79_23 e
example : tests check_138ffd036f79_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十五条（节选）　市、县级人民政府应当统筹城镇地上地下空间综合开发建设和利用，
统筹职责核对
-/
def check_c25e3eea7ada_15 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "城镇地上地下空间综合开发建设和利用"⟩
theorem rule_c25e3eea7ada_15 (e : Evidence) :
    review check_c25e3eea7ada_15 e = .met ↔ fulfilled check_c25e3eea7ada_15 e :=
  met_iff check_c25e3eea7ada_15 e
example : tests check_c25e3eea7ada_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十九条（节选）　市、县级人民政府在城镇建设中，应当统筹建设公交场站、停车场、公共厕所、市民活动场所等配套设施。
统筹职责核对
-/
def check_c25e3eea7ada_19 : Rule := ⟨"市、县级人民政府在城镇建设中，", .coordination, "统筹", "建设公交场站、停车场、公共厕所、市民活动场所等配套设施"⟩
theorem rule_c25e3eea7ada_19 (e : Evidence) :
    review check_c25e3eea7ada_19 e = .met ↔ fulfilled check_c25e3eea7ada_19 e :=
  met_iff check_c25e3eea7ada_19 e
example : tests check_c25e3eea7ada_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十三条（节选）　市、县级人民政府应当统筹规划建设城镇绿道系统。
统筹职责核对
-/
def check_c25e3eea7ada_23 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "规划建设城镇绿道系统"⟩
theorem rule_c25e3eea7ada_23 (e : Evidence) :
    review check_c25e3eea7ada_23 e = .met ↔ fulfilled check_c25e3eea7ada_23 e :=
  met_iff check_c25e3eea7ada_23 e
example : tests check_c25e3eea7ada_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
