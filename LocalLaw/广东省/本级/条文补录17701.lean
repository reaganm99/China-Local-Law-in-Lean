import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第四十二条（节选）　广播、电视、报刊、互联网等媒体开展中医药知识宣传，应当聘请中医药专业技术人员进行，以介绍疾病预防、控制、康复以及养生保健等科学知识为主要内容，不得以介绍健康、养生知识等形式变相发布中医医疗广告、中药药品广告。
相邻行为分别核对义务与禁止
-/
def check_a5727a6fbf98_42 : Rule :=
  ⟨⟨"广播、电视、报刊、互联网等媒体开展中医药知识宣传，", .duty, "聘请中医药专业技术人员进行，以介绍疾病预防、控制、康复以及养生保健等科学知识为主要内容"⟩, ⟨"", .ban, "以介绍健康、养生知识等形式变相发布中医医疗广告、中药药品广告"⟩⟩
theorem rule_a5727a6fbf98_42 (a b : Evidence) :
    review check_a5727a6fbf98_42 a b =
      (interpret check_a5727a6fbf98_42.first.mode .yes, interpret check_a5727a6fbf98_42.second.mode .yes) ↔
      (a.applies check_a5727a6fbf98_42.first = .yes ∧ a.occurrence check_a5727a6fbf98_42.first = .yes) ∧
      (b.applies check_a5727a6fbf98_42.second = .yes ∧ b.occurrence check_a5727a6fbf98_42.second = .yes) :=
  review_iff check_a5727a6fbf98_42 a b
example : tests check_a5727a6fbf98_42 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第八条（节选）　销售单位的采购人员不得采购违反本条例第五条规定的产品，销售单位必须在进货时检查验收。
相邻行为分别核对禁止与义务
-/
def check_8eac5d407c67_8 : Rule :=
  ⟨⟨"销售单位的采购人员", .ban, "采购违反本条例第五条规定的产品"⟩, ⟨"销售单位", .duty, "在进货时检查验收"⟩⟩
theorem rule_8eac5d407c67_8 (a b : Evidence) :
    review check_8eac5d407c67_8 a b =
      (interpret check_8eac5d407c67_8.first.mode .yes, interpret check_8eac5d407c67_8.second.mode .yes) ↔
      (a.applies check_8eac5d407c67_8.first = .yes ∧ a.occurrence check_8eac5d407c67_8.first = .yes) ∧
      (b.applies check_8eac5d407c67_8.second = .yes ∧ b.occurrence check_8eac5d407c67_8.second = .yes) :=
  review_iff check_8eac5d407c67_8 a b
example : tests check_8eac5d407c67_8 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当保护中小企业依法参与市场公平竞争的权利，为中小企业创造平等的市场准入条件，实施全国统一的市场准入和市场监管制度，不得对中小企业设定歧视性市场准入条件和监管措施。
相邻行为分别核对义务与禁止
-/
def check_319a5831a2b3_10 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "保护中小企业依法参与市场公平竞争的权利，为中小企业创造平等的市场准入条件，实施全国统一的市场准入和市场监管制度"⟩, ⟨"", .ban, "对中小企业设定歧视性市场准入条件和监管措施"⟩⟩
theorem rule_319a5831a2b3_10 (a b : Evidence) :
    review check_319a5831a2b3_10 a b =
      (interpret check_319a5831a2b3_10.first.mode .yes, interpret check_319a5831a2b3_10.second.mode .yes) ↔
      (a.applies check_319a5831a2b3_10.first = .yes ∧ a.occurrence check_319a5831a2b3_10.first = .yes) ∧
      (b.applies check_319a5831a2b3_10.second = .yes ∧ b.occurrence check_319a5831a2b3_10.second = .yes) :=
  review_iff check_319a5831a2b3_10 a b
example : tests check_319a5831a2b3_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十八条（节选）　在允许拖拉机通行的道路上，拖拉机可以从事货运，但是不得用于载人。
相邻行为分别核对可选行为与禁止
-/
def check_4180d4cc159d_18 : Rule :=
  ⟨⟨"在允许拖拉机通行的道路上，拖拉机", .option, "从事货运"⟩, ⟨"但是", .ban, "用于载人"⟩⟩
theorem rule_4180d4cc159d_18 (a b : Evidence) :
    review check_4180d4cc159d_18 a b =
      (interpret check_4180d4cc159d_18.first.mode .yes, interpret check_4180d4cc159d_18.second.mode .yes) ↔
      (a.applies check_4180d4cc159d_18.first = .yes ∧ a.occurrence check_4180d4cc159d_18.first = .yes) ∧
      (b.applies check_4180d4cc159d_18.second = .yes ∧ b.occurrence check_4180d4cc159d_18.second = .yes) :=
  review_iff check_4180d4cc159d_18 a b
example : tests check_4180d4cc159d_18 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第二十条（节选）　对内容相同或者相近的代表建议、批评和意见，承办单位可以合并办理，但应当分别答复每位代表。
相邻行为分别核对可选行为与义务
-/
def check_80a74871a5b7_20 : Rule :=
  ⟨⟨"对内容相同或者相近的代表建议、批评和意见，承办单位", .option, "合并办理"⟩, ⟨"但", .duty, "分别答复每位代表"⟩⟩
theorem rule_80a74871a5b7_20 (a b : Evidence) :
    review check_80a74871a5b7_20 a b =
      (interpret check_80a74871a5b7_20.first.mode .yes, interpret check_80a74871a5b7_20.second.mode .yes) ↔
      (a.applies check_80a74871a5b7_20.first = .yes ∧ a.occurrence check_80a74871a5b7_20.first = .yes) ∧
      (b.applies check_80a74871a5b7_20.second = .yes ∧ b.occurrence check_80a74871a5b7_20.second = .yes) :=
  review_iff check_80a74871a5b7_20 a b
example : tests check_80a74871a5b7_20 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十八条（节选）　监督检查部门应当定期向社会公布有严重不正当竞争行为的经营者及主要事实，但应当对经营者的正当商业秘密保密。
相邻行为分别核对义务与义务
-/
def check_1cd413525f61_18 : Rule :=
  ⟨⟨"监督检查部门", .duty, "定期向社会公布有严重不正当竞争行为的经营者及主要事实"⟩, ⟨"但", .duty, "对经营者的正当商业秘密保密"⟩⟩
theorem rule_1cd413525f61_18 (a b : Evidence) :
    review check_1cd413525f61_18 a b =
      (interpret check_1cd413525f61_18.first.mode .yes, interpret check_1cd413525f61_18.second.mode .yes) ↔
      (a.applies check_1cd413525f61_18.first = .yes ∧ a.occurrence check_1cd413525f61_18.first = .yes) ∧
      (b.applies check_1cd413525f61_18.second = .yes ∧ b.occurrence check_1cd413525f61_18.second = .yes) :=
  review_iff check_1cd413525f61_18 a b
example : tests check_1cd413525f61_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十七条（节选）　律师公开发表与案件有关的言论，应当依法、客观、公正、审慎，不得以歪曲事实真相、明显违背社会公序良俗等方式，发表恶意诽谤他人的言论，或者发表其他明显违反律师职业伦理、职业道德和执业纪律的言论。
相邻行为分别核对义务与禁止
-/
def check_3f7309f9e04f_47 : Rule :=
  ⟨⟨"律师公开发表与案件有关的言论，", .duty, "依法、客观、公正、审慎"⟩, ⟨"", .ban, "以歪曲事实真相、明显违背社会公序良俗等方式，发表恶意诽谤他人的言论，或者发表其他明显违反律师职业伦理、职业道德和执业纪律的言论"⟩⟩
theorem rule_3f7309f9e04f_47 (a b : Evidence) :
    review check_3f7309f9e04f_47 a b =
      (interpret check_3f7309f9e04f_47.first.mode .yes, interpret check_3f7309f9e04f_47.second.mode .yes) ↔
      (a.applies check_3f7309f9e04f_47.first = .yes ∧ a.occurrence check_3f7309f9e04f_47.first = .yes) ∧
      (b.applies check_3f7309f9e04f_47.second = .yes ∧ b.occurrence check_3f7309f9e04f_47.second = .yes) :=
  review_iff check_3f7309f9e04f_47 a b
example : tests check_3f7309f9e04f_47 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三十条（节选）　应当通过村民会议决定的事项，不得由村民代表会议、村民委员会或者村民小组会议代替。
相邻行为分别核对义务与禁止
-/
def check_232e4e643036_30 : Rule :=
  ⟨⟨"", .duty, "通过村民会议决定的事项"⟩, ⟨"", .ban, "由村民代表会议、村民委员会或者村民小组会议代替"⟩⟩
theorem rule_232e4e643036_30 (a b : Evidence) :
    review check_232e4e643036_30 a b =
      (interpret check_232e4e643036_30.first.mode .yes, interpret check_232e4e643036_30.second.mode .yes) ↔
      (a.applies check_232e4e643036_30.first = .yes ∧ a.occurrence check_232e4e643036_30.first = .yes) ∧
      (b.applies check_232e4e643036_30.second = .yes ∧ b.occurrence check_232e4e643036_30.second = .yes) :=
  review_iff check_232e4e643036_30 a b
example : tests check_232e4e643036_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第十三条（节选）　车用气瓶充装单位除应当遵守第十二条第三项至第九项规定外，还应当在充装前确认车用气瓶充装介质与机动车登记证书载明的燃料种类相符;
相邻行为分别核对义务与义务
-/
def check_77abbe477540_13 : Rule :=
  ⟨⟨"车用气瓶充装单位除", .duty, "遵守第十二条第三项至第九项规定外"⟩, ⟨"还", .duty, "在充装前确认车用气瓶充装介质与机动车登记证书载明的燃料种类相符"⟩⟩
theorem rule_77abbe477540_13 (a b : Evidence) :
    review check_77abbe477540_13 a b =
      (interpret check_77abbe477540_13.first.mode .yes, interpret check_77abbe477540_13.second.mode .yes) ↔
      (a.applies check_77abbe477540_13.first = .yes ∧ a.occurrence check_77abbe477540_13.first = .yes) ∧
      (b.applies check_77abbe477540_13.second = .yes ∧ b.occurrence check_77abbe477540_13.second = .yes) :=
  review_iff check_77abbe477540_13 a b
example : tests check_77abbe477540_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十一条（节选）　行政管理部门、公安派出所和乡镇、街道承担流动人口服务管理工作的机构及其工作人员对工作过程中所获悉的有关流动人口信息应当予以保密，不得用于法定职责以外的用途。
相邻行为分别核对义务与禁止
-/
def check_a6d1dc385501_21 : Rule :=
  ⟨⟨"行政管理部门、公安派出所和乡镇、街道承担流动人口服务管理工作的机构及其工作人员对工作过程中所获悉的有关流动人口信息", .duty, "予以保密"⟩, ⟨"", .ban, "用于法定职责以外的用途"⟩⟩
theorem rule_a6d1dc385501_21 (a b : Evidence) :
    review check_a6d1dc385501_21 a b =
      (interpret check_a6d1dc385501_21.first.mode .yes, interpret check_a6d1dc385501_21.second.mode .yes) ↔
      (a.applies check_a6d1dc385501_21.first = .yes ∧ a.occurrence check_a6d1dc385501_21.first = .yes) ∧
      (b.applies check_a6d1dc385501_21.second = .yes ∧ b.occurrence check_a6d1dc385501_21.second = .yes) :=
  review_iff check_a6d1dc385501_21 a b
example : tests check_a6d1dc385501_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十五条（节选）　申请取得港口经营许可，应当有固定的经营场所，有与经营业务相适应的设施、设备、专业技术人员和管理人员，并应当具备法律、法规规定的其他条件。
相邻行为分别核对义务与义务
-/
def check_5cb5fa1f73a2_15 : Rule :=
  ⟨⟨"申请取得港口经营许可，", .duty, "有固定的经营场所，有与经营业务相适应的设施、设备、专业技术人员和管理人员"⟩, ⟨"并", .duty, "具备法律、法规规定的其他条件"⟩⟩
theorem rule_5cb5fa1f73a2_15 (a b : Evidence) :
    review check_5cb5fa1f73a2_15 a b =
      (interpret check_5cb5fa1f73a2_15.first.mode .yes, interpret check_5cb5fa1f73a2_15.second.mode .yes) ↔
      (a.applies check_5cb5fa1f73a2_15.first = .yes ∧ a.occurrence check_5cb5fa1f73a2_15.first = .yes) ∧
      (b.applies check_5cb5fa1f73a2_15.second = .yes ∧ b.occurrence check_5cb5fa1f73a2_15.second = .yes) :=
  review_iff check_5cb5fa1f73a2_15 a b
example : tests check_5cb5fa1f73a2_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十七条（节选）　对尸体应当就近、就地火化，不得举行遗体告别仪式或者用遗体进行其他形式的丧葬活动。
相邻行为分别核对义务与禁止
-/
def check_e2a7e3873933_27 : Rule :=
  ⟨⟨"对尸体", .duty, "就近、就地火化"⟩, ⟨"", .ban, "举行遗体告别仪式或者用遗体进行其他形式的丧葬活动"⟩⟩
theorem rule_e2a7e3873933_27 (a b : Evidence) :
    review check_e2a7e3873933_27 a b =
      (interpret check_e2a7e3873933_27.first.mode .yes, interpret check_e2a7e3873933_27.second.mode .yes) ↔
      (a.applies check_e2a7e3873933_27.first = .yes ∧ a.occurrence check_e2a7e3873933_27.first = .yes) ∧
      (b.applies check_e2a7e3873933_27.second = .yes ∧ b.occurrence check_e2a7e3873933_27.second = .yes) :=
  review_iff check_e2a7e3873933_27 a b
example : tests check_e2a7e3873933_27 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十三条（节选）　县级以上人民政府机构编制管理机关实施监督检查时，应当严格执行规定的程序，发现违反本条例规定的行为，应当向本级人民政府提出处理意见和建议。
相邻行为分别核对义务与义务
-/
def check_1606ed57b61b_33 : Rule :=
  ⟨⟨"县级以上人民政府机构编制管理机关实施监督检查时，", .duty, "严格执行规定的程序，发现违反本条例规定的行为"⟩, ⟨"", .duty, "向本级人民政府提出处理意见和建议"⟩⟩
theorem rule_1606ed57b61b_33 (a b : Evidence) :
    review check_1606ed57b61b_33 a b =
      (interpret check_1606ed57b61b_33.first.mode .yes, interpret check_1606ed57b61b_33.second.mode .yes) ↔
      (a.applies check_1606ed57b61b_33.first = .yes ∧ a.occurrence check_1606ed57b61b_33.first = .yes) ∧
      (b.applies check_1606ed57b61b_33.second = .yes ∧ b.occurrence check_1606ed57b61b_33.second = .yes) :=
  review_iff check_1606ed57b61b_33 a b
example : tests check_1606ed57b61b_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十五条（节选）　起草地方性法规修订草案时，起草单位应当对该地方性法规设定的行政许可的实施情况进行重点评价，对没有达到预期效果或不适应经济社会发展要求的行政许可，应当提出修改或废止建议。
相邻行为分别核对义务与义务
-/
def check_dcb392ab084b_25 : Rule :=
  ⟨⟨"起草地方性法规修订草案时，起草单位", .duty, "对该地方性法规设定的行政许可的实施情况进行重点评价，对没有达到预期效果或不适应经济社会发展要求的行政许可"⟩, ⟨"", .duty, "提出修改或废止建议"⟩⟩
theorem rule_dcb392ab084b_25 (a b : Evidence) :
    review check_dcb392ab084b_25 a b =
      (interpret check_dcb392ab084b_25.first.mode .yes, interpret check_dcb392ab084b_25.second.mode .yes) ↔
      (a.applies check_dcb392ab084b_25.first = .yes ∧ a.occurrence check_dcb392ab084b_25.first = .yes) ∧
      (b.applies check_dcb392ab084b_25.second = .yes ∧ b.occurrence check_dcb392ab084b_25.second = .yes) :=
  review_iff check_dcb392ab084b_25 a b
example : tests check_dcb392ab084b_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
