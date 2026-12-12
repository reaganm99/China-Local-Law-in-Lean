import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十九条（节选）　承接学校保险工作的保险公司及其代理人应当积极参与人民调解工作。
办理程度核对
-/
def check_96a78d067c72_29 : Rule := ⟨"承接学校保险工作的保险公司及其代理人", .quality, "积极", "参与人民调解工作"⟩
theorem rule_96a78d067c72_29 (e : Evidence) :
    review check_96a78d067c72_29 e = .met ↔ fulfilled check_96a78d067c72_29 e :=
  met_iff check_96a78d067c72_29 e
example : tests check_96a78d067c72_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十一条（节选）　市政、市容环卫和园林绿化等用水应当优先使用再生水、收集利用雨水。
行动优先性核对
-/
def check_e6bc8387b3b0_41 : Rule := ⟨"市政、市容环卫和园林绿化等用水", .priority, "优先", "使用再生水、收集利用雨水"⟩
theorem rule_e6bc8387b3b0_41 (e : Evidence) :
    review check_e6bc8387b3b0_41 e = .met ↔ fulfilled check_e6bc8387b3b0_41 e :=
  met_iff check_e6bc8387b3b0_41 e
example : tests check_e6bc8387b3b0_41 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三条（节选）　市、县（区）发改、财政、自然资源、生态环境、市场监管、应急管理、供水、供电、供气等有关部门和单位，应当按照各自职责做好供热用热相关工作。
行动与明示依据核对
-/
def check_196f303b1151_3 : Rule := ⟨"市、县（区）发改、财政、自然资源、生态环境、市场监管、应急管理、供水、供电、供气等有关部门和单位，", .reference, "按照各自职责", "做好供热用热相关工作"⟩
theorem rule_196f303b1151_3 (e : Evidence) :
    review check_196f303b1151_3 e = .met ↔ fulfilled check_196f303b1151_3 e :=
  met_iff check_196f303b1151_3 e
example : tests check_196f303b1151_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第九条（节选）　热电联产集中供热项目在采暖期应当优先保障供热。
行动优先性核对
-/
def check_196f303b1151_9 : Rule := ⟨"热电联产集中供热项目在采暖期", .priority, "优先", "保障供热"⟩
theorem rule_196f303b1151_9 (e : Evidence) :
    review check_196f303b1151_9 e = .met ↔ fulfilled check_196f303b1151_9 e :=
  met_iff check_196f303b1151_9 e
example : tests check_196f303b1151_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第七条（节选）　城市重点公共绿地必须按审定的规划进行建设。
行动与明示依据核对
-/
def check_e67948b6bf9f_7 : Rule := ⟨"城市重点公共绿地", .reference, "按审定的规划", "进行建设"⟩
theorem rule_e67948b6bf9f_7 (e : Evidence) :
    review check_e67948b6bf9f_7 e = .met ↔ fulfilled check_e67948b6bf9f_7 e :=
  met_iff check_e67948b6bf9f_7 e
example : tests check_e67948b6bf9f_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第十八条（节选）　广播、影视、网络、报刊等新闻媒体应当积极开展烟草烟雾有害健康的公益性宣传活动。
办理程度核对
-/
def check_0910a5af7287_18 : Rule := ⟨"广播、影视、网络、报刊等新闻媒体", .quality, "积极", "开展烟草烟雾有害健康的公益性宣传活动"⟩
theorem rule_0910a5af7287_18 (e : Evidence) :
    review check_0910a5af7287_18 e = .met ↔ fulfilled check_0910a5af7287_18 e :=
  met_iff check_0910a5af7287_18 e
example : tests check_0910a5af7287_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第六条（节选）　养犬人应当依法规范养犬、文明科学养犬，
行动合法性核对
-/
def check_f2baaa8d7e87_6 : Rule := ⟨"养犬人", .lawful, "依法", "规范养犬、文明科学养犬"⟩
theorem rule_f2baaa8d7e87_6 (e : Evidence) :
    review check_f2baaa8d7e87_6 e = .met ↔ fulfilled check_f2baaa8d7e87_6 e :=
  met_iff check_f2baaa8d7e87_6 e
example : tests check_f2baaa8d7e87_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十条（节选）　市、县（区）人民政府相关部门应当积极推动养老产业发展，
办理程度核对
-/
def check_e0f019f0edb5_10 : Rule := ⟨"市、县（区）人民政府相关部门", .quality, "积极", "推动养老产业发展"⟩
theorem rule_e0f019f0edb5_10 (e : Evidence) :
    review check_e0f019f0edb5_10 e = .met ↔ fulfilled check_e0f019f0edb5_10 e :=
  met_iff check_e0f019f0edb5_10 e
example : tests check_e0f019f0edb5_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第二十二条（节选）　居家社区养老服务设施建设，应当充分考虑为老年人服务的便利性和服务半径等因素，
办理程度核对
-/
def check_e0f019f0edb5_22 : Rule := ⟨"居家社区养老服务设施建设，", .quality, "充分", "考虑为老年人服务的便利性和服务半径等因素"⟩
theorem rule_e0f019f0edb5_22 (e : Evidence) :
    review check_e0f019f0edb5_22 e = .met ↔ fulfilled check_e0f019f0edb5_22 e :=
  met_iff check_e0f019f0edb5_22 e
example : tests check_e0f019f0edb5_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十三条（节选）　绿化承包者的开发建设项目应当按照南北两山绿化规划的要求进行前期论证、立项和设计，
行动与明示依据核对
-/
def check_c7b9dc5af577_23 : Rule := ⟨"绿化承包者的开发建设项目", .reference, "按照南北两山绿化规划的要求", "进行前期论证、立项和设计"⟩
theorem rule_c7b9dc5af577_23 (e : Evidence) :
    review check_c7b9dc5af577_23 e = .met ↔ fulfilled check_c7b9dc5af577_23 e :=
  met_iff check_c7b9dc5af577_23 e
example : tests check_c7b9dc5af577_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十二条（节选）　常务委员会法制工作机构对移交的修改建议和草案修改建议稿，应当认真组织研究和修改，
办理程度核对
-/
def check_e40e3e9871ba_42 : Rule := ⟨"常务委员会法制工作机构对移交的修改建议和草案修改建议稿，", .quality, "认真", "组织研究和修改"⟩
theorem rule_e40e3e9871ba_42 (e : Evidence) :
    review check_e40e3e9871ba_42 e = .met ↔ fulfilled check_e40e3e9871ba_42 e :=
  met_iff check_e40e3e9871ba_42 e
example : tests check_e40e3e9871ba_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十九条（节选）　新城建设应当科学确定区域功能和产业结构，
办理程度核对
-/
def check_63e4f5ba690c_59 : Rule := ⟨"新城建设", .quality, "科学", "确定区域功能和产业结构"⟩
theorem rule_63e4f5ba690c_59 (e : Evidence) :
    review check_63e4f5ba690c_59 e = .met ↔ fulfilled check_63e4f5ba690c_59 e :=
  met_iff check_63e4f5ba690c_59 e
example : tests check_63e4f5ba690c_59 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十条（节选）　市、县（区）人民政府应当充分发挥全社会在城市安全发展中的作用，
办理程度核对
-/
def check_8329ec8dcfcf_10 : Rule := ⟨"市、县（区）人民政府", .quality, "充分", "发挥全社会在城市安全发展中的作用"⟩
theorem rule_8329ec8dcfcf_10 (e : Evidence) :
    review check_8329ec8dcfcf_10 e = .met ↔ fulfilled check_8329ec8dcfcf_10 e :=
  met_iff check_8329ec8dcfcf_10 e
example : tests check_8329ec8dcfcf_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十七条（节选）　城市照明设施的建设和改造应当积极推广应用新光源、新技术、新设备，
办理程度核对
-/
def check_2d08586e9de8_47 : Rule := ⟨"城市照明设施的建设和改造", .quality, "积极", "推广应用新光源、新技术、新设备"⟩
theorem rule_2d08586e9de8_47 (e : Evidence) :
    review check_2d08586e9de8_47 e = .met ↔ fulfilled check_2d08586e9de8_47 e :=
  met_iff check_2d08586e9de8_47 e
example : tests check_2d08586e9de8_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十四条（节选）　农贸市场、社区市场应当逐步设立无公害蔬菜检测点。
办理程度核对
-/
def check_903d833d992e_24 : Rule := ⟨"农贸市场、社区市场", .quality, "逐步", "设立无公害蔬菜检测点"⟩
theorem rule_903d833d992e_24 (e : Evidence) :
    review check_903d833d992e_24 e = .met ↔ fulfilled check_903d833d992e_24 e :=
  met_iff check_903d833d992e_24 e
example : tests check_903d833d992e_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第八条（节选）　市、县（区）人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_cb1297de6897_8 : Rule := ⟨"市、县（区）人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_cb1297de6897_8 (e : Evidence) :
    review check_cb1297de6897_8 e = .met ↔ fulfilled check_cb1297de6897_8 e :=
  met_iff check_cb1297de6897_8 e
example : tests check_cb1297de6897_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第二十四条（节选）　从事殡葬服务，经营殡葬设备、殡葬用品，应当严格执行国家和省、市有关物价和收费的规定，
办理程度核对
-/
def check_1bbf353f357e_24 : Rule := ⟨"从事殡葬服务，经营殡葬设备、殡葬用品，", .quality, "严格", "执行国家和省、市有关物价和收费的规定"⟩
theorem rule_1bbf353f357e_24 (e : Evidence) :
    review check_1bbf353f357e_24 e = .met ↔ fulfilled check_1bbf353f357e_24 e :=
  met_iff check_1bbf353f357e_24 e
example : tests check_1bbf353f357e_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十五条（节选）　市、县（区）人民政府应当有效发挥公共政策引导和健康教育协会等非政府组织的作用，
办理程度核对
-/
def check_8633607682b5_25 : Rule := ⟨"市、县（区）人民政府", .quality, "有效", "发挥公共政策引导和健康教育协会等非政府组织的作用"⟩
theorem rule_8633607682b5_25 (e : Evidence) :
    review check_8633607682b5_25 e = .met ↔ fulfilled check_8633607682b5_25 e :=
  met_iff check_8633607682b5_25 e
example : tests check_8633607682b5_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十四条（节选）　综合开发应当充分利用地上、地下空间资源，
办理程度核对
-/
def check_2472ad7ec116_14 : Rule := ⟨"综合开发", .quality, "充分", "利用地上、地下空间资源"⟩
theorem rule_2472ad7ec116_14 (e : Evidence) :
    review check_2472ad7ec116_14 e = .met ↔ fulfilled check_2472ad7ec116_14 e :=
  met_iff check_2472ad7ec116_14 e
example : tests check_2472ad7ec116_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十三条（节选）　基本建设项目和旅游发展活动应当严格遵守文物保护法律法规，
办理程度核对
-/
def check_e5b7f3e671d2_13 : Rule := ⟨"基本建设项目和旅游发展活动", .quality, "严格", "遵守文物保护法律法规"⟩
theorem rule_e5b7f3e671d2_13 (e : Evidence) :
    review check_e5b7f3e671d2_13 e = .met ↔ fulfilled check_e5b7f3e671d2_13 e :=
  met_iff check_e5b7f3e671d2_13 e
example : tests check_e5b7f3e671d2_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关部门应当依法保障兰州牛肉拉面产业用地有效供给，
行动合法性核对
-/
def check_738d7c8bed5c_33 : Rule := ⟨"市、县（区）人民政府及其有关部门", .lawful, "依法", "保障兰州牛肉拉面产业用地有效供给"⟩
theorem rule_738d7c8bed5c_33 (e : Evidence) :
    review check_738d7c8bed5c_33 e = .met ↔ fulfilled check_738d7c8bed5c_33 e :=
  met_iff check_738d7c8bed5c_33 e
example : tests check_738d7c8bed5c_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十条（节选）　在保护区内的单位、居民和经批准进入保护区的人员，应当严格遵守保护区的各项管理制度，
办理程度核对
-/
def check_0f0b676b9184_10 : Rule := ⟨"在保护区内的单位、居民和经批准进入保护区的人员，", .quality, "严格", "遵守保护区的各项管理制度"⟩
theorem rule_0f0b676b9184_10 (e : Evidence) :
    review check_0f0b676b9184_10 e = .met ↔ fulfilled check_0f0b676b9184_10 e :=
  met_iff check_0f0b676b9184_10 e
example : tests check_0f0b676b9184_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
