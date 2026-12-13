import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十九条（节选）　各地、各部门和单位经考核不合格的，不得授予综合性荣誉称号；其单位主管人员和直接责任人，不得评为先进个人。
同句分段核对禁止与禁止
-/
def check_3daff42bd4b6_49 : Rule :=
  ⟨⟨"各地、各部门和单位经考核不合格的，", .ban, "授予综合性荣誉称号"⟩, ⟨"其单位主管人员和直接责任人，", .ban, "评为先进个人"⟩⟩
theorem rule_3daff42bd4b6_49 (a b : Evidence) :
    review check_3daff42bd4b6_49 a b =
      (interpret check_3daff42bd4b6_49.first.mode .yes, interpret check_3daff42bd4b6_49.second.mode .yes) ↔
      (a.applies check_3daff42bd4b6_49.first = .yes ∧ a.occurrence check_3daff42bd4b6_49.first = .yes) ∧
      (b.applies check_3daff42bd4b6_49.second = .yes ∧ b.occurrence check_3daff42bd4b6_49.second = .yes) :=
  review_iff check_3daff42bd4b6_49 a b
example : tests check_3daff42bd4b6_49 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十七条（节选）　承发包双方应当严格履行依法签定的建筑工程合同，违约应当依法承担违约责任。
同句分段核对义务与义务
-/
def check_3ed6fe051900_27 : Rule :=
  ⟨⟨"承发包双方", .duty, "严格履行依法签定的建筑工程合同"⟩, ⟨"违约", .duty, "依法承担违约责任"⟩⟩
theorem rule_3ed6fe051900_27 (a b : Evidence) :
    review check_3ed6fe051900_27 a b =
      (interpret check_3ed6fe051900_27.first.mode .yes, interpret check_3ed6fe051900_27.second.mode .yes) ↔
      (a.applies check_3ed6fe051900_27.first = .yes ∧ a.occurrence check_3ed6fe051900_27.first = .yes) ∧
      (b.applies check_3ed6fe051900_27.second = .yes ∧ b.occurrence check_3ed6fe051900_27.second = .yes) :=
  review_iff check_3ed6fe051900_27 a b
example : tests check_3ed6fe051900_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十三条（节选）　公共管理和服务机构对列入有条件共享的公共数据，应当说明理由并明确共享条件；对列入不予共享的公共数据，应当提供相关法律、法规或者国家有关规定。
同句分段核对义务与义务
-/
def check_2f1dadf24251_33 : Rule :=
  ⟨⟨"公共管理和服务机构对列入有条件共享的公共数据，", .duty, "说明理由并明确共享条件"⟩, ⟨"对列入不予共享的公共数据，", .duty, "提供相关法律、法规或者国家有关规定"⟩⟩
theorem rule_2f1dadf24251_33 (a b : Evidence) :
    review check_2f1dadf24251_33 a b =
      (interpret check_2f1dadf24251_33.first.mode .yes, interpret check_2f1dadf24251_33.second.mode .yes) ↔
      (a.applies check_2f1dadf24251_33.first = .yes ∧ a.occurrence check_2f1dadf24251_33.first = .yes) ∧
      (b.applies check_2f1dadf24251_33.second = .yes ∧ b.occurrence check_2f1dadf24251_33.second = .yes) :=
  review_iff check_2f1dadf24251_33 a b
example : tests check_2f1dadf24251_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十九条（节选）　数据处理者应当按照个人授权范围依法依规收集、持有、托管和使用个人信息相关数据，不得过度收集个人信息相关数据。
同句分段核对义务与禁止
-/
def check_2f1dadf24251_39 : Rule :=
  ⟨⟨"数据处理者", .duty, "按照个人授权范围依法依规收集、持有、托管和使用个人信息相关数据"⟩, ⟨"", .ban, "过度收集个人信息相关数据"⟩⟩
theorem rule_2f1dadf24251_39 (a b : Evidence) :
    review check_2f1dadf24251_39 a b =
      (interpret check_2f1dadf24251_39.first.mode .yes, interpret check_2f1dadf24251_39.second.mode .yes) ↔
      (a.applies check_2f1dadf24251_39.first = .yes ∧ a.occurrence check_2f1dadf24251_39.first = .yes) ∧
      (b.applies check_2f1dadf24251_39.second = .yes ∧ b.occurrence check_2f1dadf24251_39.second = .yes) :=
  review_iff check_2f1dadf24251_39 a b
example : tests check_2f1dadf24251_39 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十四条（节选）　数据交易可以通过依法设立的数据交易场所进行，也可以依法自行交易。
同句分段核对可选行为与可选行为
-/
def check_2f1dadf24251_44 : Rule :=
  ⟨⟨"数据交易", .option, "通过依法设立的数据交易场所进行"⟩, ⟨"也", .option, "依法自行交易"⟩⟩
theorem rule_2f1dadf24251_44 (a b : Evidence) :
    review check_2f1dadf24251_44 a b =
      (interpret check_2f1dadf24251_44.first.mode .yes, interpret check_2f1dadf24251_44.second.mode .yes) ↔
      (a.applies check_2f1dadf24251_44.first = .yes ∧ a.occurrence check_2f1dadf24251_44.first = .yes) ∧
      (b.applies check_2f1dadf24251_44.second = .yes ∧ b.occurrence check_2f1dadf24251_44.second = .yes) :=
  review_iff check_2f1dadf24251_44 a b
example : tests check_2f1dadf24251_44 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十二条（节选）　学校对未成年学生实施教育惩戒或者处分的，应当依据有关规定听取未成年学生及其父母或者其他监护人的陈述和申辩，并对申辩的内容予以书面答复，不得因申辩加重对未成年学生的处分。
同句分段核对义务与禁止
-/
def check_5206f77c34a1_12 : Rule :=
  ⟨⟨"学校对未成年学生实施教育惩戒或者处分的，", .duty, "依据有关规定听取未成年学生及其父母或者其他监护人的陈述和申辩，并对申辩的内容予以书面答复"⟩, ⟨"", .ban, "因申辩加重对未成年学生的处分"⟩⟩
theorem rule_5206f77c34a1_12 (a b : Evidence) :
    review check_5206f77c34a1_12 a b =
      (interpret check_5206f77c34a1_12.first.mode .yes, interpret check_5206f77c34a1_12.second.mode .yes) ↔
      (a.applies check_5206f77c34a1_12.first = .yes ∧ a.occurrence check_5206f77c34a1_12.first = .yes) ∧
      (b.applies check_5206f77c34a1_12.second = .yes ∧ b.occurrence check_5206f77c34a1_12.second = .yes) :=
  review_iff check_5206f77c34a1_12 a b
example : tests check_5206f77c34a1_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第二十六条（节选）　经营者应当在显著位置设置未成年人禁入、限入标志；对难以判明是否是未成年人的，应当要求其出示身份证件。
同句分段核对义务与义务
-/
def check_5206f77c34a1_26 : Rule :=
  ⟨⟨"经营者", .duty, "在显著位置设置未成年人禁入、限入标志"⟩, ⟨"对难以判明是否是未成年人的，", .duty, "要求其出示身份证件"⟩⟩
theorem rule_5206f77c34a1_26 (a b : Evidence) :
    review check_5206f77c34a1_26 a b =
      (interpret check_5206f77c34a1_26.first.mode .yes, interpret check_5206f77c34a1_26.second.mode .yes) ↔
      (a.applies check_5206f77c34a1_26.first = .yes ∧ a.occurrence check_5206f77c34a1_26.first = .yes) ∧
      (b.applies check_5206f77c34a1_26.second = .yes ∧ b.occurrence check_5206f77c34a1_26.second = .yes) :=
  review_iff check_5206f77c34a1_26 a b
example : tests check_5206f77c34a1_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第八条（节选）　村民委员会选举前，应当依法对村民委员会成员进行离任经济责任审计，审计结果应当在公示登记参加选举村民的名单之前公布。
同句分段核对义务与义务
-/
def check_dbf913d3f972_8 : Rule :=
  ⟨⟨"村民委员会选举前，", .duty, "依法对村民委员会成员进行离任经济责任审计"⟩, ⟨"审计结果", .duty, "在公示登记参加选举村民的名单之前公布"⟩⟩
theorem rule_dbf913d3f972_8 (a b : Evidence) :
    review check_dbf913d3f972_8 a b =
      (interpret check_dbf913d3f972_8.first.mode .yes, interpret check_dbf913d3f972_8.second.mode .yes) ↔
      (a.applies check_dbf913d3f972_8.first = .yes ∧ a.occurrence check_dbf913d3f972_8.first = .yes) ∧
      (b.applies check_dbf913d3f972_8.second = .yes ∧ b.occurrence check_dbf913d3f972_8.second = .yes) :=
  review_iff check_dbf913d3f972_8 a b
example : tests check_dbf913d3f972_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十七条（节选）　对名单有异议的，应当在选举日前提出，村民选举委员会应当及时复核并作出处理。
同句分段核对义务与义务
-/
def check_dbf913d3f972_27 : Rule :=
  ⟨⟨"对名单有异议的，", .duty, "在选举日前提出"⟩, ⟨"村民选举委员会", .duty, "及时复核并作出处理"⟩⟩
theorem rule_dbf913d3f972_27 (a b : Evidence) :
    review check_dbf913d3f972_27 a b =
      (interpret check_dbf913d3f972_27.first.mode .yes, interpret check_dbf913d3f972_27.second.mode .yes) ↔
      (a.applies check_dbf913d3f972_27.first = .yes ∧ a.occurrence check_dbf913d3f972_27.first = .yes) ∧
      (b.applies check_dbf913d3f972_27.second = .yes ∧ b.occurrence check_dbf913d3f972_27.second = .yes) :=
  review_iff check_dbf913d3f972_27 a b
example : tests check_dbf913d3f972_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十四条（节选）　起草地方标准应当进行调查分析，标准之间应当协调配套。
同句分段核对义务与义务
-/
def check_6faa9a96f8e2_14 : Rule :=
  ⟨⟨"起草地方标准", .duty, "进行调查分析"⟩, ⟨"标准之间", .duty, "协调配套"⟩⟩
theorem rule_6faa9a96f8e2_14 (a b : Evidence) :
    review check_6faa9a96f8e2_14 a b =
      (interpret check_6faa9a96f8e2_14.first.mode .yes, interpret check_6faa9a96f8e2_14.second.mode .yes) ↔
      (a.applies check_6faa9a96f8e2_14.first = .yes ∧ a.occurrence check_6faa9a96f8e2_14.first = .yes) ∧
      (b.applies check_6faa9a96f8e2_14.second = .yes ∧ b.occurrence check_6faa9a96f8e2_14.second = .yes) :=
  review_iff check_6faa9a96f8e2_14 a b
example : tests check_6faa9a96f8e2_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十四条（节选）　企业应当公开其执行的强制性标准、推荐性标准以及团体标准或者企业标准的编号和名称；执行企业标准的，还应当公开产品的性能指标和服务的功能指标。
同句分段核对义务与义务
-/
def check_6faa9a96f8e2_34 : Rule :=
  ⟨⟨"企业", .duty, "公开其执行的强制性标准、推荐性标准以及团体标准或者企业标准的编号和名称"⟩, ⟨"执行企业标准的，还", .duty, "公开产品的性能指标和服务的功能指标"⟩⟩
theorem rule_6faa9a96f8e2_34 (a b : Evidence) :
    review check_6faa9a96f8e2_34 a b =
      (interpret check_6faa9a96f8e2_34.first.mode .yes, interpret check_6faa9a96f8e2_34.second.mode .yes) ↔
      (a.applies check_6faa9a96f8e2_34.first = .yes ∧ a.occurrence check_6faa9a96f8e2_34.first = .yes) ∧
      (b.applies check_6faa9a96f8e2_34.second = .yes ∧ b.occurrence check_6faa9a96f8e2_34.second = .yes) :=
  review_iff check_6faa9a96f8e2_34 a b
example : tests check_6faa9a96f8e2_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十五条（节选）　企业应当按照标准组织生产经营活动，其生产的产品、提供的服务应当符合企业自我声明公开标准的技术要求。
同句分段核对义务与义务
-/
def check_6faa9a96f8e2_35 : Rule :=
  ⟨⟨"企业", .duty, "按照标准组织生产经营活动"⟩, ⟨"其生产的产品、提供的服务", .duty, "符合企业自我声明公开标准的技术要求"⟩⟩
theorem rule_6faa9a96f8e2_35 (a b : Evidence) :
    review check_6faa9a96f8e2_35 a b =
      (interpret check_6faa9a96f8e2_35.first.mode .yes, interpret check_6faa9a96f8e2_35.second.mode .yes) ↔
      (a.applies check_6faa9a96f8e2_35.first = .yes ∧ a.occurrence check_6faa9a96f8e2_35.first = .yes) ∧
      (b.applies check_6faa9a96f8e2_35.second = .yes ∧ b.occurrence check_6faa9a96f8e2_35.second = .yes) :=
  review_iff check_6faa9a96f8e2_35 a b
example : tests check_6faa9a96f8e2_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十五条（节选）　棉花交易、信息管理服务平台等运营者应当加强棉花交易信息数据管理，不得泄露、篡改、损毁棉花交易信息数据，保障棉花交易信息数据安全。
同句分段核对义务与禁止
-/
def check_f236b964ad48_15 : Rule :=
  ⟨⟨"棉花交易、信息管理服务平台等运营者", .duty, "加强棉花交易信息数据管理"⟩, ⟨"", .ban, "泄露、篡改、损毁棉花交易信息数据，保障棉花交易信息数据安全"⟩⟩
theorem rule_f236b964ad48_15 (a b : Evidence) :
    review check_f236b964ad48_15 a b =
      (interpret check_f236b964ad48_15.first.mode .yes, interpret check_f236b964ad48_15.second.mode .yes) ↔
      (a.applies check_f236b964ad48_15.first = .yes ∧ a.occurrence check_f236b964ad48_15.first = .yes) ∧
      (b.applies check_f236b964ad48_15.second = .yes ∧ b.occurrence check_f236b964ad48_15.second = .yes) :=
  review_iff check_f236b964ad48_15 a b
example : tests check_f236b964ad48_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十一条（节选）　任何组织和个人不得利用宗教妨碍社会秩序、工作秩序和生活秩序，不得干预国家行政、司法、教育、文化、婚姻、计划生育和继承等制度。
同句分段核对禁止与禁止
-/
def check_8a20a2d4bd7c_41 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "利用宗教妨碍社会秩序、工作秩序和生活秩序"⟩, ⟨"", .ban, "干预国家行政、司法、教育、文化、婚姻、计划生育和继承等制度"⟩⟩
theorem rule_8a20a2d4bd7c_41 (a b : Evidence) :
    review check_8a20a2d4bd7c_41 a b =
      (interpret check_8a20a2d4bd7c_41.first.mode .yes, interpret check_8a20a2d4bd7c_41.second.mode .yes) ↔
      (a.applies check_8a20a2d4bd7c_41.first = .yes ∧ a.occurrence check_8a20a2d4bd7c_41.first = .yes) ∧
      (b.applies check_8a20a2d4bd7c_41.second = .yes ∧ b.occurrence check_8a20a2d4bd7c_41.second = .yes) :=
  review_iff check_8a20a2d4bd7c_41 a b
example : tests check_8a20a2d4bd7c_41 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十六条（节选）　已经实施的建设项目对气候资源造成重大不利影响的，县级以上气象主管机构应当向项目所在地人民政府提出整改建议，项目所在地人民政府应当责成有关部门和建设单位采取相应的补救措施。
同句分段核对义务与义务
-/
def check_23e9330b4222_26 : Rule :=
  ⟨⟨"已经实施的建设项目对气候资源造成重大不利影响的，县级以上气象主管机构", .duty, "向项目所在地人民政府提出整改建议"⟩, ⟨"项目所在地人民政府", .duty, "责成有关部门和建设单位采取相应的补救措施"⟩⟩
theorem rule_23e9330b4222_26 (a b : Evidence) :
    review check_23e9330b4222_26 a b =
      (interpret check_23e9330b4222_26.first.mode .yes, interpret check_23e9330b4222_26.second.mode .yes) ↔
      (a.applies check_23e9330b4222_26.first = .yes ∧ a.occurrence check_23e9330b4222_26.first = .yes) ∧
      (b.applies check_23e9330b4222_26.second = .yes ∧ b.occurrence check_23e9330b4222_26.second = .yes) :=
  review_iff check_23e9330b4222_26 a b
example : tests check_23e9330b4222_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十八条（节选）　按照天然流势或者防洪工程的设计标准或者经批准的运行方案下泄的洪水，下游地区不得设障阻水或缩小河道的过水能力；上游不得随意增大下泄流量。
同句分段核对禁止与禁止
-/
def check_4345d7e6c99b_28 : Rule :=
  ⟨⟨"按照天然流势或者防洪工程的设计标准或者经批准的运行方案下泄的洪水，下游地区", .ban, "设障阻水或缩小河道的过水能力"⟩, ⟨"上游", .ban, "随意增大下泄流量"⟩⟩
theorem rule_4345d7e6c99b_28 (a b : Evidence) :
    review check_4345d7e6c99b_28 a b =
      (interpret check_4345d7e6c99b_28.first.mode .yes, interpret check_4345d7e6c99b_28.second.mode .yes) ↔
      (a.applies check_4345d7e6c99b_28.first = .yes ∧ a.occurrence check_4345d7e6c99b_28.first = .yes) ∧
      (b.applies check_4345d7e6c99b_28.second = .yes ∧ b.occurrence check_4345d7e6c99b_28.second = .yes) :=
  review_iff check_4345d7e6c99b_28 a b
example : tests check_4345d7e6c99b_28 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三十三条（节选）　县级以上人民政府司法行政部门应当加强法治宣传教育评估工作，可以委托第三方评估机构对法治宣传教育工作的进度、质量、成效和创新情况进行评估。
同句分段核对义务与可选行为
-/
def check_ac328a986f09_33 : Rule :=
  ⟨⟨"县级以上人民政府司法行政部门", .duty, "加强法治宣传教育评估工作"⟩, ⟨"", .option, "委托第三方评估机构对法治宣传教育工作的进度、质量、成效和创新情况进行评估"⟩⟩
theorem rule_ac328a986f09_33 (a b : Evidence) :
    review check_ac328a986f09_33 a b =
      (interpret check_ac328a986f09_33.first.mode .yes, interpret check_ac328a986f09_33.second.mode .yes) ↔
      (a.applies check_ac328a986f09_33.first = .yes ∧ a.occurrence check_ac328a986f09_33.first = .yes) ∧
      (b.applies check_ac328a986f09_33.second = .yes ∧ b.occurrence check_ac328a986f09_33.second = .yes) :=
  review_iff check_ac328a986f09_33 a b
example : tests check_ac328a986f09_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十六条（节选）　机关、团体、企事业单位的内设清真食堂,其采购、保管和烹饪人员中应当有食用清真食品饮食习惯民族的人员，库房、烹饪工具、计量器具、食品运输车辆以及生产场地必须专用。
同句分段核对义务与义务
-/
def check_570a15be391c_16 : Rule :=
  ⟨⟨"机关、团体、企事业单位的内设清真食堂,其采购、保管和烹饪人员中", .duty, "有食用清真食品饮食习惯民族的人员"⟩, ⟨"库房、烹饪工具、计量器具、食品运输车辆以及生产场地", .duty, "专用"⟩⟩
theorem rule_570a15be391c_16 (a b : Evidence) :
    review check_570a15be391c_16 a b =
      (interpret check_570a15be391c_16.first.mode .yes, interpret check_570a15be391c_16.second.mode .yes) ↔
      (a.applies check_570a15be391c_16.first = .yes ∧ a.occurrence check_570a15be391c_16.first = .yes) ∧
      (b.applies check_570a15be391c_16.second = .yes ∧ b.occurrence check_570a15be391c_16.second = .yes) :=
  review_iff check_570a15be391c_16 a b
example : tests check_570a15be391c_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十二条（节选）　街道办事处、乡镇人民政府接到建设单位、业主或者其委托的物业服务人提交成立业主大会的书面报告后，经核实符合召开业主大会条件的，应当在收到报告之日起三十日内成立业主大会筹备组，也可以根据物业管理区域实际情况主动组织成立筹备组。
同句分段核对义务与可选行为
-/
def check_4ff48313a194_22 : Rule :=
  ⟨⟨"街道办事处、乡镇人民政府接到建设单位、业主或者其委托的物业服务人提交成立业主大会的书面报告后，经核实符合召开业主大会条件的，", .duty, "在收到报告之日起三十日内成立业主大会筹备组"⟩, ⟨"也", .option, "根据物业管理区域实际情况主动组织成立筹备组"⟩⟩
theorem rule_4ff48313a194_22 (a b : Evidence) :
    review check_4ff48313a194_22 a b =
      (interpret check_4ff48313a194_22.first.mode .yes, interpret check_4ff48313a194_22.second.mode .yes) ↔
      (a.applies check_4ff48313a194_22.first = .yes ∧ a.occurrence check_4ff48313a194_22.first = .yes) ∧
      (b.applies check_4ff48313a194_22.second = .yes ∧ b.occurrence check_4ff48313a194_22.second = .yes) :=
  review_iff check_4ff48313a194_22 a b
example : tests check_4ff48313a194_22 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十九条（节选）　业主、物业使用人在既有住宅区车位增设充电设施的，应当向供电企业申请报装，不得擅自增设。
同句分段核对义务与禁止
-/
def check_4ff48313a194_69 : Rule :=
  ⟨⟨"业主、物业使用人在既有住宅区车位增设充电设施的，", .duty, "向供电企业申请报装"⟩, ⟨"", .ban, "擅自增设"⟩⟩
theorem rule_4ff48313a194_69 (a b : Evidence) :
    review check_4ff48313a194_69 a b =
      (interpret check_4ff48313a194_69.first.mode .yes, interpret check_4ff48313a194_69.second.mode .yes) ↔
      (a.applies check_4ff48313a194_69.first = .yes ∧ a.occurrence check_4ff48313a194_69.first = .yes) ∧
      (b.applies check_4ff48313a194_69.second = .yes ∧ b.occurrence check_4ff48313a194_69.second = .yes) :=
  review_iff check_4ff48313a194_69 a b
example : tests check_4ff48313a194_69 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十九条（节选）　对业主数量较少的老旧住宅区，县（市、区）人民政府住房城乡建设主管部门可以依据多数业主的意愿合理整合物业管理区域，也可以组织协调多个老旧住宅区共同委托一个物业服务人管理。
同句分段核对可选行为与可选行为
-/
def check_4ff48313a194_79 : Rule :=
  ⟨⟨"对业主数量较少的老旧住宅区，县（市、区）人民政府住房城乡建设主管部门", .option, "依据多数业主的意愿合理整合物业管理区域"⟩, ⟨"也", .option, "组织协调多个老旧住宅区共同委托一个物业服务人管理"⟩⟩
theorem rule_4ff48313a194_79 (a b : Evidence) :
    review check_4ff48313a194_79 a b =
      (interpret check_4ff48313a194_79.first.mode .yes, interpret check_4ff48313a194_79.second.mode .yes) ↔
      (a.applies check_4ff48313a194_79.first = .yes ∧ a.occurrence check_4ff48313a194_79.first = .yes) ∧
      (b.applies check_4ff48313a194_79.second = .yes ∧ b.occurrence check_4ff48313a194_79.second = .yes) :=
  review_iff check_4ff48313a194_79 a b
example : tests check_4ff48313a194_79 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十五条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府应当加强玛纳斯非物质文化遗产保护利用设施建设；文化和旅游主管部门应当为代表性传承人提供传承场所。
同句分段核对义务与义务
-/
def check_f1681b35eb3d_15 : Rule :=
  ⟨⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府", .duty, "加强玛纳斯非物质文化遗产保护利用设施建设"⟩, ⟨"文化和旅游主管部门", .duty, "为代表性传承人提供传承场所"⟩⟩
theorem rule_f1681b35eb3d_15 (a b : Evidence) :
    review check_f1681b35eb3d_15 a b =
      (interpret check_f1681b35eb3d_15.first.mode .yes, interpret check_f1681b35eb3d_15.second.mode .yes) ↔
      (a.applies check_f1681b35eb3d_15.first = .yes ∧ a.occurrence check_f1681b35eb3d_15.first = .yes) ∧
      (b.applies check_f1681b35eb3d_15.second = .yes ∧ b.occurrence check_f1681b35eb3d_15.second = .yes) :=
  review_iff check_f1681b35eb3d_15 a b
example : tests check_f1681b35eb3d_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十条（节选）　编制工业、农业、畜牧业、林业、水利、交通、旅游、城市建设、园区发展、能源、自然资源开发等有关专项规划，应当依法进行环境影响评价，并向该专项规划审批机关提交环境影响评价报告书；审批机关审批专项规划时，应当将环境保护主管部门出具的书面审查意见和环境影响报告书结论作为决策的重要依据。
同句分段核对义务与义务
-/
def check_b58c4cce1097_20 : Rule :=
  ⟨⟨"编制工业、农业、畜牧业、林业、水利、交通、旅游、城市建设、园区发展、能源、自然资源开发等有关专项规划，", .duty, "依法进行环境影响评价，并向该专项规划审批机关提交环境影响评价报告书"⟩, ⟨"审批机关审批专项规划时，", .duty, "将环境保护主管部门出具的书面审查意见和环境影响报告书结论作为决策的重要依据"⟩⟩
theorem rule_b58c4cce1097_20 (a b : Evidence) :
    review check_b58c4cce1097_20 a b =
      (interpret check_b58c4cce1097_20.first.mode .yes, interpret check_b58c4cce1097_20.second.mode .yes) ↔
      (a.applies check_b58c4cce1097_20.first = .yes ∧ a.occurrence check_b58c4cce1097_20.first = .yes) ∧
      (b.applies check_b58c4cce1097_20.second = .yes ∧ b.occurrence check_b58c4cce1097_20.second = .yes) :=
  review_iff check_b58c4cce1097_20 a b
example : tests check_b58c4cce1097_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十条（节选）　任何单位和个人不得在水源涵养区、饮用水水源保护区内和河流、湖泊、水库周围建设重化工、涉重金属等工业污染项目；对已建成的工业污染项目，当地人民政府应当组织限期搬迁。
同句分段核对禁止与义务
-/
def check_b58c4cce1097_30 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "在水源涵养区、饮用水水源保护区内和河流、湖泊、水库周围建设重化工、涉重金属等工业污染项目"⟩, ⟨"对已建成的工业污染项目，当地人民政府", .duty, "组织限期搬迁"⟩⟩
theorem rule_b58c4cce1097_30 (a b : Evidence) :
    review check_b58c4cce1097_30 a b =
      (interpret check_b58c4cce1097_30.first.mode .yes, interpret check_b58c4cce1097_30.second.mode .yes) ↔
      (a.applies check_b58c4cce1097_30.first = .yes ∧ a.occurrence check_b58c4cce1097_30.first = .yes) ∧
      (b.applies check_b58c4cce1097_30.second = .yes ∧ b.occurrence check_b58c4cce1097_30.second = .yes) :=
  review_iff check_b58c4cce1097_30 a b
example : tests check_b58c4cce1097_30 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十六条（节选）　城市建成区内不得建设高污染的火电、化工、冶金、造纸、钢铁、建材等工业项目；已经建成的，应当逐步搬迁。
同句分段核对禁止与义务
-/
def check_b58c4cce1097_36 : Rule :=
  ⟨⟨"城市建成区内", .ban, "建设高污染的火电、化工、冶金、造纸、钢铁、建材等工业项目"⟩, ⟨"已经建成的，", .duty, "逐步搬迁"⟩⟩
theorem rule_b58c4cce1097_36 (a b : Evidence) :
    review check_b58c4cce1097_36 a b =
      (interpret check_b58c4cce1097_36.first.mode .yes, interpret check_b58c4cce1097_36.second.mode .yes) ↔
      (a.applies check_b58c4cce1097_36.first = .yes ∧ a.occurrence check_b58c4cce1097_36.first = .yes) ∧
      (b.applies check_b58c4cce1097_36.second = .yes ∧ b.occurrence check_b58c4cce1097_36.second = .yes) :=
  review_iff check_b58c4cce1097_36 a b
example : tests check_b58c4cce1097_36 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十二条（节选）　对农业农村主管部门依法进行的监督检查，有关单位和个人应当予以配合，不得拒绝、阻挠。
同句分段核对义务与禁止
-/
def check_fa1568400a61_32 : Rule :=
  ⟨⟨"对农业农村主管部门依法进行的监督检查，有关单位和个人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻挠"⟩⟩
theorem rule_fa1568400a61_32 (a b : Evidence) :
    review check_fa1568400a61_32 a b =
      (interpret check_fa1568400a61_32.first.mode .yes, interpret check_fa1568400a61_32.second.mode .yes) ↔
      (a.applies check_fa1568400a61_32.first = .yes ∧ a.occurrence check_fa1568400a61_32.first = .yes) ∧
      (b.applies check_fa1568400a61_32.second = .yes ∧ b.occurrence check_fa1568400a61_32.second = .yes) :=
  review_iff check_fa1568400a61_32 a b
example : tests check_fa1568400a61_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十八条（节选）　勘查施工作业不得阻碍灌溉、防洪等活动，不得损害灌溉、防洪设施和其他生产设施。
同句分段核对禁止与禁止
-/
def check_262cd64c1084_18 : Rule :=
  ⟨⟨"勘查施工作业", .ban, "阻碍灌溉、防洪等活动"⟩, ⟨"", .ban, "损害灌溉、防洪设施和其他生产设施"⟩⟩
theorem rule_262cd64c1084_18 (a b : Evidence) :
    review check_262cd64c1084_18 a b =
      (interpret check_262cd64c1084_18.first.mode .yes, interpret check_262cd64c1084_18.second.mode .yes) ↔
      (a.applies check_262cd64c1084_18.first = .yes ∧ a.occurrence check_262cd64c1084_18.first = .yes) ∧
      (b.applies check_262cd64c1084_18.second = .yes ∧ b.occurrence check_262cd64c1084_18.second = .yes) :=
  review_iff check_262cd64c1084_18 a b
example : tests check_262cd64c1084_18 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十五条（节选）　仲裁、律师事务、公证、司法鉴定、基层法律服务等组织应当加强自身信用建设，依法公平公正执业，其执业人员应当诚信规范执业行为。
同句分段核对义务与义务
-/
def check_e1a22fb29741_15 : Rule :=
  ⟨⟨"仲裁、律师事务、公证、司法鉴定、基层法律服务等组织", .duty, "加强自身信用建设，依法公平公正执业"⟩, ⟨"其执业人员", .duty, "诚信规范执业行为"⟩⟩
theorem rule_e1a22fb29741_15 (a b : Evidence) :
    review check_e1a22fb29741_15 a b =
      (interpret check_e1a22fb29741_15.first.mode .yes, interpret check_e1a22fb29741_15.second.mode .yes) ↔
      (a.applies check_e1a22fb29741_15.first = .yes ∧ a.occurrence check_e1a22fb29741_15.first = .yes) ∧
      (b.applies check_e1a22fb29741_15.second = .yes ∧ b.occurrence check_e1a22fb29741_15.second = .yes) :=
  review_iff check_e1a22fb29741_15 a b
example : tests check_e1a22fb29741_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十五条（节选）　科普经费和受赠的科普财物，应当专项用于科普事业，任何单位或者个人不得克扣、截留、挪用、贪污。
同句分段核对义务与禁止
-/
def check_48693efb5448_25 : Rule :=
  ⟨⟨"科普经费和受赠的科普财物，", .duty, "专项用于科普事业"⟩, ⟨"任何单位或者个人", .ban, "克扣、截留、挪用、贪污"⟩⟩
theorem rule_48693efb5448_25 (a b : Evidence) :
    review check_48693efb5448_25 a b =
      (interpret check_48693efb5448_25.first.mode .yes, interpret check_48693efb5448_25.second.mode .yes) ↔
      (a.applies check_48693efb5448_25.first = .yes ∧ a.occurrence check_48693efb5448_25.first = .yes) ∧
      (b.applies check_48693efb5448_25.second = .yes ∧ b.occurrence check_48693efb5448_25.second = .yes) :=
  review_iff check_48693efb5448_25 a b
example : tests check_48693efb5448_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十条（节选）　任何单位和个人不得侵占、损毁或者擅自拆除政府投资建设的粮食流通基础设施，不得擅自改变其用途。
同句分段核对禁止与禁止
-/
def check_66cf3fe83bc4_30 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "侵占、损毁或者擅自拆除政府投资建设的粮食流通基础设施"⟩, ⟨"", .ban, "擅自改变其用途"⟩⟩
theorem rule_66cf3fe83bc4_30 (a b : Evidence) :
    review check_66cf3fe83bc4_30 a b =
      (interpret check_66cf3fe83bc4_30.first.mode .yes, interpret check_66cf3fe83bc4_30.second.mode .yes) ↔
      (a.applies check_66cf3fe83bc4_30.first = .yes ∧ a.occurrence check_66cf3fe83bc4_30.first = .yes) ∧
      (b.applies check_66cf3fe83bc4_30.second = .yes ∧ b.occurrence check_66cf3fe83bc4_30.second = .yes) :=
  review_iff check_66cf3fe83bc4_30 a b
example : tests check_66cf3fe83bc4_30 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三十五条（节选）　粮食收购企业应当向收购地的县级人民政府粮食和储备行政管理部门定期报告粮食收购数量等有关情况；其中，跨省、自治区、直辖市收购粮食的，还应当向本企业所在地的县级人民政府粮食和储备行政管理部门报告有关情况。
同句分段核对义务与义务
-/
def check_66cf3fe83bc4_35 : Rule :=
  ⟨⟨"粮食收购企业", .duty, "向收购地的县级人民政府粮食和储备行政管理部门定期报告粮食收购数量等有关情况"⟩, ⟨"其中，跨省、自治区、直辖市收购粮食的，还", .duty, "向本企业所在地的县级人民政府粮食和储备行政管理部门报告有关情况"⟩⟩
theorem rule_66cf3fe83bc4_35 (a b : Evidence) :
    review check_66cf3fe83bc4_35 a b =
      (interpret check_66cf3fe83bc4_35.first.mode .yes, interpret check_66cf3fe83bc4_35.second.mode .yes) ↔
      (a.applies check_66cf3fe83bc4_35.first = .yes ∧ a.occurrence check_66cf3fe83bc4_35.first = .yes) ∧
      (b.applies check_66cf3fe83bc4_35.second = .yes ∧ b.occurrence check_66cf3fe83bc4_35.second = .yes) :=
  review_iff check_66cf3fe83bc4_35 a b
example : tests check_66cf3fe83bc4_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十一条（节选）　粮食运输工具、包装材料应当符合国家标准和技术规范，不得使用被污染的运输工具或者包装材料运输、包装粮食。
同句分段核对义务与禁止
-/
def check_66cf3fe83bc4_41 : Rule :=
  ⟨⟨"粮食运输工具、包装材料", .duty, "符合国家标准和技术规范"⟩, ⟨"", .ban, "使用被污染的运输工具或者包装材料运输、包装粮食"⟩⟩
theorem rule_66cf3fe83bc4_41 (a b : Evidence) :
    review check_66cf3fe83bc4_41 a b =
      (interpret check_66cf3fe83bc4_41.first.mode .yes, interpret check_66cf3fe83bc4_41.second.mode .yes) ↔
      (a.applies check_66cf3fe83bc4_41.first = .yes ∧ a.occurrence check_66cf3fe83bc4_41.first = .yes) ∧
      (b.applies check_66cf3fe83bc4_41.second = .yes ∧ b.occurrence check_66cf3fe83bc4_41.second = .yes) :=
  review_iff check_66cf3fe83bc4_41 a b
example : tests check_66cf3fe83bc4_41 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第六条（节选）　县级以上人民政府应当保持统计机构主要负责人的相对稳定；有关部门、企业、事业组织应当保持具有中级以上专业职称统计人员的相对稳定。
同句分段核对义务与义务
-/
def check_411e0661be46_6 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "保持统计机构主要负责人的相对稳定"⟩, ⟨"有关部门、企业、事业组织", .duty, "保持具有中级以上专业职称统计人员的相对稳定"⟩⟩
theorem rule_411e0661be46_6 (a b : Evidence) :
    review check_411e0661be46_6 a b =
      (interpret check_411e0661be46_6.first.mode .yes, interpret check_411e0661be46_6.second.mode .yes) ↔
      (a.applies check_411e0661be46_6.first = .yes ∧ a.occurrence check_411e0661be46_6.first = .yes) ∧
      (b.applies check_411e0661be46_6.second = .yes ∧ b.occurrence check_411e0661be46_6.second = .yes) :=
  review_iff check_411e0661be46_6 a b
example : tests check_411e0661be46_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十五条（节选）　任何单位和个人，不得修改统计机构和统计人员依法提供的统计资料，也不得授意或强迫统计机构、统计人员违法修改。
同句分段核对禁止与禁止
-/
def check_411e0661be46_15 : Rule :=
  ⟨⟨"任何单位和个人，", .ban, "修改统计机构和统计人员依法提供的统计资料"⟩, ⟨"也", .ban, "授意或强迫统计机构、统计人员违法修改"⟩⟩
theorem rule_411e0661be46_15 (a b : Evidence) :
    review check_411e0661be46_15 a b =
      (interpret check_411e0661be46_15.first.mode .yes, interpret check_411e0661be46_15.second.mode .yes) ↔
      (a.applies check_411e0661be46_15.first = .yes ∧ a.occurrence check_411e0661be46_15.first = .yes) ∧
      (b.applies check_411e0661be46_15.second = .yes ∧ b.occurrence check_411e0661be46_15.second = .yes) :=
  review_iff check_411e0661be46_15 a b
example : tests check_411e0661be46_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十条（节选）　任何个人和组织不得利用网络编造、传播虚假信息；不得利用网络发布、传播侵害他人名誉、隐私和其他合法权益的违法信息。
同句分段核对禁止与禁止
-/
def check_d5b18d4c8fee_20 : Rule :=
  ⟨⟨"任何个人和组织", .ban, "利用网络编造、传播虚假信息"⟩, ⟨"", .ban, "利用网络发布、传播侵害他人名誉、隐私和其他合法权益的违法信息"⟩⟩
theorem rule_d5b18d4c8fee_20 (a b : Evidence) :
    review check_d5b18d4c8fee_20 a b =
      (interpret check_d5b18d4c8fee_20.first.mode .yes, interpret check_d5b18d4c8fee_20.second.mode .yes) ↔
      (a.applies check_d5b18d4c8fee_20.first = .yes ∧ a.occurrence check_d5b18d4c8fee_20.first = .yes) ∧
      (b.applies check_d5b18d4c8fee_20.second = .yes ∧ b.occurrence check_d5b18d4c8fee_20.second = .yes) :=
  review_iff check_d5b18d4c8fee_20 a b
example : tests check_d5b18d4c8fee_20 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十九条（节选）　县级以上网信部门应当统筹推动有关部门建立健全网络投诉、举报制度，并向社会公开接受投诉、举报的方式，对举报经查证属实的可以按照有关规定给予奖励。
同句分段核对义务与可选行为
-/
def check_d5b18d4c8fee_29 : Rule :=
  ⟨⟨"县级以上网信部门", .duty, "统筹推动有关部门建立健全网络投诉、举报制度，并向社会公开接受投诉、举报的方式"⟩, ⟨"对举报经查证属实的", .option, "按照有关规定给予奖励"⟩⟩
theorem rule_d5b18d4c8fee_29 (a b : Evidence) :
    review check_d5b18d4c8fee_29 a b =
      (interpret check_d5b18d4c8fee_29.first.mode .yes, interpret check_d5b18d4c8fee_29.second.mode .yes) ↔
      (a.applies check_d5b18d4c8fee_29.first = .yes ∧ a.occurrence check_d5b18d4c8fee_29.first = .yes) ∧
      (b.applies check_d5b18d4c8fee_29.second = .yes ∧ b.occurrence check_d5b18d4c8fee_29.second = .yes) :=
  review_iff check_d5b18d4c8fee_29 a b
example : tests check_d5b18d4c8fee_29 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十九条（节选）　任何单位和个人不得降低或者取消老年人享受的各项优惠服务或者优惠待遇，不得附加任何条件限制老年人享受各项优惠服务或者优惠待遇。
同句分段核对禁止与禁止
-/
def check_5483536fd485_19 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "降低或者取消老年人享受的各项优惠服务或者优惠待遇"⟩, ⟨"", .ban, "附加任何条件限制老年人享受各项优惠服务或者优惠待遇"⟩⟩
theorem rule_5483536fd485_19 (a b : Evidence) :
    review check_5483536fd485_19 a b =
      (interpret check_5483536fd485_19.first.mode .yes, interpret check_5483536fd485_19.second.mode .yes) ↔
      (a.applies check_5483536fd485_19.first = .yes ∧ a.occurrence check_5483536fd485_19.first = .yes) ∧
      (b.applies check_5483536fd485_19.second = .yes ∧ b.occurrence check_5483536fd485_19.second = .yes) :=
  review_iff check_5483536fd485_19 a b
example : tests check_5483536fd485_19 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十五条（节选）　职工代表大会依法通过的决议、决定、办法和方案，对本单位及其全体职工均具有约束力，非经职工代表大会同意不得变更；如需修改，应当提请职工代表大会按法定程序重新审议表决。
同句分段核对禁止与义务
-/
def check_f5bd4de48afe_15 : Rule :=
  ⟨⟨"职工代表大会依法通过的决议、决定、办法和方案，对本单位及其全体职工均具有约束力，非经职工代表大会同意", .ban, "变更"⟩, ⟨"如需修改，", .duty, "提请职工代表大会按法定程序重新审议表决"⟩⟩
theorem rule_f5bd4de48afe_15 (a b : Evidence) :
    review check_f5bd4de48afe_15 a b =
      (interpret check_f5bd4de48afe_15.first.mode .yes, interpret check_f5bd4de48afe_15.second.mode .yes) ↔
      (a.applies check_f5bd4de48afe_15.first = .yes ∧ a.occurrence check_f5bd4de48afe_15.first = .yes) ∧
      (b.applies check_f5bd4de48afe_15.second = .yes ∧ b.occurrence check_f5bd4de48afe_15.second = .yes) :=
  review_iff check_f5bd4de48afe_15 a b
example : tests check_f5bd4de48afe_15 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十条（节选）　以量值为结算依据的商品量、服务量的实际值与结算值应当一致，其计量偏差应当符合国家和自治区有关规定。
同句分段核对义务与义务
-/
def check_5b2bb085cd4e_10 : Rule :=
  ⟨⟨"以量值为结算依据的商品量、服务量的实际值与结算值", .duty, "一致"⟩, ⟨"其计量偏差", .duty, "符合国家和自治区有关规定"⟩⟩
theorem rule_5b2bb085cd4e_10 (a b : Evidence) :
    review check_5b2bb085cd4e_10 a b =
      (interpret check_5b2bb085cd4e_10.first.mode .yes, interpret check_5b2bb085cd4e_10.second.mode .yes) ↔
      (a.applies check_5b2bb085cd4e_10.first = .yes ∧ a.occurrence check_5b2bb085cd4e_10.first = .yes) ∧
      (b.applies check_5b2bb085cd4e_10.second = .yes ∧ b.occurrence check_5b2bb085cd4e_10.second = .yes) :=
  review_iff check_5b2bb085cd4e_10 a b
example : tests check_5b2bb085cd4e_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十六条（节选）　巡游出租汽车客运经营者通过网络预约方式揽客，可以按照计价器显示金额或者网络预约出租汽车计价规则收取运费；收取运费方式应当事先在网约车平台以醒目方式告知乘客。
同句分段核对可选行为与义务
-/
def check_cf90d061170f_16 : Rule :=
  ⟨⟨"巡游出租汽车客运经营者通过网络预约方式揽客，", .option, "按照计价器显示金额或者网络预约出租汽车计价规则收取运费"⟩, ⟨"收取运费方式", .duty, "事先在网约车平台以醒目方式告知乘客"⟩⟩
theorem rule_cf90d061170f_16 (a b : Evidence) :
    review check_cf90d061170f_16 a b =
      (interpret check_cf90d061170f_16.first.mode .yes, interpret check_cf90d061170f_16.second.mode .yes) ↔
      (a.applies check_cf90d061170f_16.first = .yes ∧ a.occurrence check_cf90d061170f_16.first = .yes) ∧
      (b.applies check_cf90d061170f_16.second = .yes ∧ b.occurrence check_cf90d061170f_16.second = .yes) :=
  review_iff check_cf90d061170f_16 a b
example : tests check_cf90d061170f_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第八条（节选）　县级以上人民政府应当将邮政、快递服务设施建设纳入土地利用总体规划、城乡规划、综合交通运输体系规划，其中智能快件箱、快递末端综合服务场所还应当纳入公共服务设施规划。
同句分段核对义务与义务
-/
def check_2a37d639f7de_8 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "将邮政、快递服务设施建设纳入土地利用总体规划、城乡规划、综合交通运输体系规划"⟩, ⟨"其中智能快件箱、快递末端综合服务场所还", .duty, "纳入公共服务设施规划"⟩⟩
theorem rule_2a37d639f7de_8 (a b : Evidence) :
    review check_2a37d639f7de_8 a b =
      (interpret check_2a37d639f7de_8.first.mode .yes, interpret check_2a37d639f7de_8.second.mode .yes) ↔
      (a.applies check_2a37d639f7de_8.first = .yes ∧ a.occurrence check_2a37d639f7de_8.first = .yes) ∧
      (b.applies check_2a37d639f7de_8.second = .yes ∧ b.occurrence check_2a37d639f7de_8.second = .yes) :=
  review_iff check_2a37d639f7de_8 a b
example : tests check_2a37d639f7de_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十三条（节选）　改为委托代办网点的，应当具备办理信件、印刷品、包裹寄递以及邮政汇兑等邮政普遍服务和特殊服务业务能力，不得降低邮政普遍服务标准。
同句分段核对义务与禁止
-/
def check_2a37d639f7de_23 : Rule :=
  ⟨⟨"改为委托代办网点的，", .duty, "具备办理信件、印刷品、包裹寄递以及邮政汇兑等邮政普遍服务和特殊服务业务能力"⟩, ⟨"", .ban, "降低邮政普遍服务标准"⟩⟩
theorem rule_2a37d639f7de_23 (a b : Evidence) :
    review check_2a37d639f7de_23 a b =
      (interpret check_2a37d639f7de_23.first.mode .yes, interpret check_2a37d639f7de_23.second.mode .yes) ↔
      (a.applies check_2a37d639f7de_23.first = .yes ∧ a.occurrence check_2a37d639f7de_23.first = .yes) ∧
      (b.applies check_2a37d639f7de_23.second = .yes ∧ b.occurrence check_2a37d639f7de_23.second = .yes) :=
  review_iff check_2a37d639f7de_23 a b
example : tests check_2a37d639f7de_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十四条（节选）　邮政业务代办人员、邮件代收人员应当迅速、安全、准确投递邮件；对无法投递的邮件应当在收到邮件后五日内退还邮政企业处理。
同句分段核对义务与义务
-/
def check_2a37d639f7de_24 : Rule :=
  ⟨⟨"邮政业务代办人员、邮件代收人员", .duty, "迅速、安全、准确投递邮件"⟩, ⟨"对无法投递的邮件", .duty, "在收到邮件后五日内退还邮政企业处理"⟩⟩
theorem rule_2a37d639f7de_24 (a b : Evidence) :
    review check_2a37d639f7de_24 a b =
      (interpret check_2a37d639f7de_24.first.mode .yes, interpret check_2a37d639f7de_24.second.mode .yes) ↔
      (a.applies check_2a37d639f7de_24.first = .yes ∧ a.occurrence check_2a37d639f7de_24.first = .yes) ∧
      (b.applies check_2a37d639f7de_24.second = .yes ∧ b.occurrence check_2a37d639f7de_24.second = .yes) :=
  review_iff check_2a37d639f7de_24 a b
example : tests check_2a37d639f7de_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十一条（节选）　任何单位和个人不得生产、销售未经监制的邮政用品、用具，不得伪造、盗用他人的生产监制证书。
同句分段核对禁止与禁止
-/
def check_2a37d639f7de_51 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "生产、销售未经监制的邮政用品、用具"⟩, ⟨"", .ban, "伪造、盗用他人的生产监制证书"⟩⟩
theorem rule_2a37d639f7de_51 (a b : Evidence) :
    review check_2a37d639f7de_51 a b =
      (interpret check_2a37d639f7de_51.first.mode .yes, interpret check_2a37d639f7de_51.second.mode .yes) ↔
      (a.applies check_2a37d639f7de_51.first = .yes ∧ a.occurrence check_2a37d639f7de_51.first = .yes) ∧
      (b.applies check_2a37d639f7de_51.second = .yes ∧ b.occurrence check_2a37d639f7de_51.second = .yes) :=
  review_iff check_2a37d639f7de_51 a b
example : tests check_2a37d639f7de_51 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十一条（节选）　建设项目对国家和自治区重点保护野生植物的生长环境造成不利影响的，建设单位提交的环境影响报告书中必须对此作出评价；环境保护部门在审批环境影响报告书时，应当征求野生植物行政主管部门的意见。
同句分段核对义务与义务
-/
def check_e2f21b789202_11 : Rule :=
  ⟨⟨"建设项目对国家和自治区重点保护野生植物的生长环境造成不利影响的，建设单位提交的环境影响报告书中", .duty, "对此作出评价"⟩, ⟨"环境保护部门在审批环境影响报告书时，", .duty, "征求野生植物行政主管部门的意见"⟩⟩
theorem rule_e2f21b789202_11 (a b : Evidence) :
    review check_e2f21b789202_11 a b =
      (interpret check_e2f21b789202_11.first.mode .yes, interpret check_e2f21b789202_11.second.mode .yes) ↔
      (a.applies check_e2f21b789202_11.first = .yes ∧ a.occurrence check_e2f21b789202_11.first = .yes) ∧
      (b.applies check_e2f21b789202_11.second = .yes ∧ b.occurrence check_e2f21b789202_11.second = .yes) :=
  review_iff check_e2f21b789202_11 a b
example : tests check_e2f21b789202_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十四条（节选）　在国家和自治区重点保护野生植物物种、珍稀濒危野生植物物种的天然分布区，应当依照有关法律、法规的规定建立自然保护区；在其他区域，可以根据实际情况建立国家和自治区重点保护野生植物保护点或者设立保护标志。
同句分段核对义务与可选行为
-/
def check_e2f21b789202_14 : Rule :=
  ⟨⟨"在国家和自治区重点保护野生植物物种、珍稀濒危野生植物物种的天然分布区，", .duty, "依照有关法律、法规的规定建立自然保护区"⟩, ⟨"在其他区域，", .option, "根据实际情况建立国家和自治区重点保护野生植物保护点或者设立保护标志"⟩⟩
theorem rule_e2f21b789202_14 (a b : Evidence) :
    review check_e2f21b789202_14 a b =
      (interpret check_e2f21b789202_14.first.mode .yes, interpret check_e2f21b789202_14.second.mode .yes) ↔
      (a.applies check_e2f21b789202_14.first = .yes ∧ a.occurrence check_e2f21b789202_14.first = .yes) ∧
      (b.applies check_e2f21b789202_14.second = .yes ∧ b.occurrence check_e2f21b789202_14.second = .yes) :=
  review_iff check_e2f21b789202_14 a b
example : tests check_e2f21b789202_14 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十一条（节选）　出售、收购自治区一级保护野生植物，应当向自治区野生植物行政主管部门提出申请；出售、收购自治区二级保护野生植物，应当向州、市（地）野生植物行政主管部门提出申请。
同句分段核对义务与义务
-/
def check_e2f21b789202_21 : Rule :=
  ⟨⟨"出售、收购自治区一级保护野生植物，", .duty, "向自治区野生植物行政主管部门提出申请"⟩, ⟨"出售、收购自治区二级保护野生植物，", .duty, "向州、市（地）野生植物行政主管部门提出申请"⟩⟩
theorem rule_e2f21b789202_21 (a b : Evidence) :
    review check_e2f21b789202_21 a b =
      (interpret check_e2f21b789202_21.first.mode .yes, interpret check_e2f21b789202_21.second.mode .yes) ↔
      (a.applies check_e2f21b789202_21.first = .yes ∧ a.occurrence check_e2f21b789202_21.first = .yes) ∧
      (b.applies check_e2f21b789202_21.second = .yes ∧ b.occurrence check_e2f21b789202_21.second = .yes) :=
  review_iff check_e2f21b789202_21 a b
example : tests check_e2f21b789202_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第八条（节选）　协商会议议定的事项应当制发会议纪要，三方应当共同遵守执行。
同句分段核对义务与义务
-/
def check_505ecf508649_8 : Rule :=
  ⟨⟨"协商会议议定的事项", .duty, "制发会议纪要"⟩, ⟨"三方", .duty, "共同遵守执行"⟩⟩
theorem rule_505ecf508649_8 (a b : Evidence) :
    review check_505ecf508649_8 a b =
      (interpret check_505ecf508649_8.first.mode .yes, interpret check_505ecf508649_8.second.mode .yes) ↔
      (a.applies check_505ecf508649_8.first = .yes ∧ a.occurrence check_505ecf508649_8.first = .yes) ∧
      (b.applies check_505ecf508649_8.second = .yes ∧ b.occurrence check_505ecf508649_8.second = .yes) :=
  review_iff check_505ecf508649_8 a b
example : tests check_505ecf508649_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十五条（节选）　用人单位工会工作人员不得担任用人单位协商代表；用人单位负责人、高级管理人员、实际控制人、出资人及其近亲属、本单位的人力资源部门负责人以及其他有利害关系可能影响集体协商结果的人员，不得担任职工方的协商代表。
同句分段核对禁止与禁止
-/
def check_505ecf508649_25 : Rule :=
  ⟨⟨"用人单位工会工作人员", .ban, "担任用人单位协商代表"⟩, ⟨"用人单位负责人、高级管理人员、实际控制人、出资人及其近亲属、本单位的人力资源部门负责人以及其他有利害关系可能影响集体协商结果的人员，", .ban, "担任职工方的协商代表"⟩⟩
theorem rule_505ecf508649_25 (a b : Evidence) :
    review check_505ecf508649_25 a b =
      (interpret check_505ecf508649_25.first.mode .yes, interpret check_505ecf508649_25.second.mode .yes) ↔
      (a.applies check_505ecf508649_25.first = .yes ∧ a.occurrence check_505ecf508649_25.first = .yes) ∧
      (b.applies check_505ecf508649_25.second = .yes ∧ b.occurrence check_505ecf508649_25.second = .yes) :=
  review_iff check_505ecf508649_25 a b
example : tests check_505ecf508649_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十三条（节选）　用人单位拒不改正的，县级以上地方工会可以向同级人力资源和社会保障行政部门等有关部门提出《工会劳动法律监督建议书》，同级人力资源和社会保障等行政部门应当依法及时处理。
同句分段核对可选行为与义务
-/
def check_505ecf508649_43 : Rule :=
  ⟨⟨"用人单位拒不改正的，县级以上地方工会", .option, "向同级人力资源和社会保障行政部门等有关部门提出《工会劳动法律监督建议书》"⟩, ⟨"同级人力资源和社会保障等行政部门", .duty, "依法及时处理"⟩⟩
theorem rule_505ecf508649_43 (a b : Evidence) :
    review check_505ecf508649_43 a b =
      (interpret check_505ecf508649_43.first.mode .yes, interpret check_505ecf508649_43.second.mode .yes) ↔
      (a.applies check_505ecf508649_43.first = .yes ∧ a.occurrence check_505ecf508649_43.first = .yes) ∧
      (b.applies check_505ecf508649_43.second = .yes ∧ b.occurrence check_505ecf508649_43.second = .yes) :=
  review_iff check_505ecf508649_43 a b
example : tests check_505ecf508649_43 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第七条（节选）　企业应当支持劳动者在其开业或投产后６个月内依法组建工会组织，上一级工会应当协助。
同句分段核对义务与义务
-/
def check_f13fb516ab1d_7 : Rule :=
  ⟨⟨"企业", .duty, "支持劳动者在其开业或投产后６个月内依法组建工会组织"⟩, ⟨"上一级工会", .duty, "协助"⟩⟩
theorem rule_f13fb516ab1d_7 (a b : Evidence) :
    review check_f13fb516ab1d_7 a b =
      (interpret check_f13fb516ab1d_7.first.mode .yes, interpret check_f13fb516ab1d_7.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_7.first = .yes ∧ a.occurrence check_f13fb516ab1d_7.first = .yes) ∧
      (b.applies check_f13fb516ab1d_7.second = .yes ∧ b.occurrence check_f13fb516ab1d_7.second = .yes) :=
  review_iff check_f13fb516ab1d_7 a b
example : tests check_f13fb516ab1d_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第九条（节选）　外商投资企业中，工会主席应当由中国公民担任；企业法定代表人以及与法定代表人有直系亲属关系的人员不得担任工会主席、副主席或组织员。
同句分段核对义务与禁止
-/
def check_f13fb516ab1d_9 : Rule :=
  ⟨⟨"外商投资企业中，工会主席", .duty, "由中国公民担任"⟩, ⟨"企业法定代表人以及与法定代表人有直系亲属关系的人员", .ban, "担任工会主席、副主席或组织员"⟩⟩
theorem rule_f13fb516ab1d_9 (a b : Evidence) :
    review check_f13fb516ab1d_9 a b =
      (interpret check_f13fb516ab1d_9.first.mode .yes, interpret check_f13fb516ab1d_9.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_9.first = .yes ∧ a.occurrence check_f13fb516ab1d_9.first = .yes) ∧
      (b.applies check_f13fb516ab1d_9.second = .yes ∧ b.occurrence check_f13fb516ab1d_9.second = .yes) :=
  review_iff check_f13fb516ab1d_9 a b
example : tests check_f13fb516ab1d_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十六条（节选）　工会认为处理不适当的，可以要求企业重新处理，也可以支持、帮助劳动者依法申请仲裁或提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_f13fb516ab1d_16 : Rule :=
  ⟨⟨"工会认为处理不适当的，", .option, "要求企业重新处理"⟩, ⟨"也", .option, "支持、帮助劳动者依法申请仲裁或提起诉讼"⟩⟩
theorem rule_f13fb516ab1d_16 (a b : Evidence) :
    review check_f13fb516ab1d_16 a b =
      (interpret check_f13fb516ab1d_16.first.mode .yes, interpret check_f13fb516ab1d_16.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_16.first = .yes ∧ a.occurrence check_f13fb516ab1d_16.first = .yes) ∧
      (b.applies check_f13fb516ab1d_16.second = .yes ∧ b.occurrence check_f13fb516ab1d_16.second = .yes) :=
  review_iff check_f13fb516ab1d_16 a b
example : tests check_f13fb516ab1d_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十五条（节选）　企业工会组织劳动者开展活动，一般应当在生产（工作）时间以外进行，确需占用生产（工作）时间的应当事先征得企业同意。
同句分段核对义务与义务
-/
def check_f13fb516ab1d_25 : Rule :=
  ⟨⟨"企业工会组织劳动者开展活动，一般", .duty, "在生产（工作）时间以外进行"⟩, ⟨"确需占用生产（工作）时间的", .duty, "事先征得企业同意"⟩⟩
theorem rule_f13fb516ab1d_25 (a b : Evidence) :
    review check_f13fb516ab1d_25 a b =
      (interpret check_f13fb516ab1d_25.first.mode .yes, interpret check_f13fb516ab1d_25.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_25.first = .yes ∧ a.occurrence check_f13fb516ab1d_25.first = .yes) ∧
      (b.applies check_f13fb516ab1d_25.second = .yes ∧ b.occurrence check_f13fb516ab1d_25.second = .yes) :=
  review_iff check_f13fb516ab1d_25 a b
example : tests check_f13fb516ab1d_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十九条（节选）　企业处分、解雇担任工会委员会委员的员工，应当听取同级工会委员会意见；处分担任工会主席、副主席、组织员的员工，应当听取上一级工会意见。
同句分段核对义务与义务
-/
def check_f13fb516ab1d_29 : Rule :=
  ⟨⟨"企业处分、解雇担任工会委员会委员的员工，", .duty, "听取同级工会委员会意见"⟩, ⟨"处分担任工会主席、副主席、组织员的员工，", .duty, "听取上一级工会意见"⟩⟩
theorem rule_f13fb516ab1d_29 (a b : Evidence) :
    review check_f13fb516ab1d_29 a b =
      (interpret check_f13fb516ab1d_29.first.mode .yes, interpret check_f13fb516ab1d_29.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_29.first = .yes ∧ a.occurrence check_f13fb516ab1d_29.first = .yes) ∧
      (b.applies check_f13fb516ab1d_29.second = .yes ∧ b.occurrence check_f13fb516ab1d_29.second = .yes) :=
  review_iff check_f13fb516ab1d_29 a b
example : tests check_f13fb516ab1d_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第三十条（节选）　企业认为本企业工会主席、副主席、组织员不履行其法定义务或不正确履行法定义务，损害企业或者劳动者利益的，企业或者劳动者有权向上级工会反映情况和提出意见，上级工会组织应当调查处理。
同句分段核对权利与义务
-/
def check_f13fb516ab1d_30 : Rule :=
  ⟨⟨"企业认为本企业工会主席、副主席、组织员不履行其法定义务或不正确履行法定义务，损害企业或者劳动者利益的，企业或者劳动者", .right, "向上级工会反映情况和提出意见"⟩, ⟨"上级工会组织", .duty, "调查处理"⟩⟩
theorem rule_f13fb516ab1d_30 (a b : Evidence) :
    review check_f13fb516ab1d_30 a b =
      (interpret check_f13fb516ab1d_30.first.mode .yes, interpret check_f13fb516ab1d_30.second.mode .yes) ↔
      (a.applies check_f13fb516ab1d_30.first = .yes ∧ a.occurrence check_f13fb516ab1d_30.first = .yes) ∧
      (b.applies check_f13fb516ab1d_30.second = .yes ∧ b.occurrence check_f13fb516ab1d_30.second = .yes) :=
  review_iff check_f13fb516ab1d_30 a b
example : tests check_f13fb516ab1d_30 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十七条（节选）　在干预未成年人不良行为时遇到困难的，可以向学校、村民委员会、居民委员会或者有关国家机关、社会组织等寻求帮助，相关单位或者组织应当及时提供帮助。
同句分段核对可选行为与义务
-/
def check_6ebf0ceac28a_27 : Rule :=
  ⟨⟨"在干预未成年人不良行为时遇到困难的，", .option, "向学校、村民委员会、居民委员会或者有关国家机关、社会组织等寻求帮助"⟩, ⟨"相关单位或者组织", .duty, "及时提供帮助"⟩⟩
theorem rule_6ebf0ceac28a_27 (a b : Evidence) :
    review check_6ebf0ceac28a_27 a b =
      (interpret check_6ebf0ceac28a_27.first.mode .yes, interpret check_6ebf0ceac28a_27.second.mode .yes) ↔
      (a.applies check_6ebf0ceac28a_27.first = .yes ∧ a.occurrence check_6ebf0ceac28a_27.first = .yes) ∧
      (b.applies check_6ebf0ceac28a_27.second = .yes ∧ b.occurrence check_6ebf0ceac28a_27.second = .yes) :=
  review_iff check_6ebf0ceac28a_27 a b
example : tests check_6ebf0ceac28a_27 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十条（节选）　高速公路经营者应当定期向高速公路管理机构报送高速公路及其附属设施的技术状况数据；高速公路管理机构对未达到技术规范要求的，应当责令高速公路经营者限期采取整改措施。
同句分段核对义务与义务
-/
def check_da3c012ad40b_20 : Rule :=
  ⟨⟨"高速公路经营者", .duty, "定期向高速公路管理机构报送高速公路及其附属设施的技术状况数据"⟩, ⟨"高速公路管理机构对未达到技术规范要求的，", .duty, "责令高速公路经营者限期采取整改措施"⟩⟩
theorem rule_da3c012ad40b_20 (a b : Evidence) :
    review check_da3c012ad40b_20 a b =
      (interpret check_da3c012ad40b_20.first.mode .yes, interpret check_da3c012ad40b_20.second.mode .yes) ↔
      (a.applies check_da3c012ad40b_20.first = .yes ∧ a.occurrence check_da3c012ad40b_20.first = .yes) ∧
      (b.applies check_da3c012ad40b_20.second = .yes ∧ b.occurrence check_da3c012ad40b_20.second = .yes) :=
  review_iff check_da3c012ad40b_20 a b
example : tests check_da3c012ad40b_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十八条（节选）　高速公路工作人员应当做到文明礼貌，规范服务；高速公路经营者应当加强对工作人员的业务培训和职业道德教育。
同句分段核对义务与义务
-/
def check_da3c012ad40b_28 : Rule :=
  ⟨⟨"高速公路工作人员", .duty, "做到文明礼貌，规范服务"⟩, ⟨"高速公路经营者", .duty, "加强对工作人员的业务培训和职业道德教育"⟩⟩
theorem rule_da3c012ad40b_28 (a b : Evidence) :
    review check_da3c012ad40b_28 a b =
      (interpret check_da3c012ad40b_28.first.mode .yes, interpret check_da3c012ad40b_28.second.mode .yes) ↔
      (a.applies check_da3c012ad40b_28.first = .yes ∧ a.occurrence check_da3c012ad40b_28.first = .yes) ∧
      (b.applies check_da3c012ad40b_28.second = .yes ∧ b.occurrence check_da3c012ad40b_28.second = .yes) :=
  review_iff check_da3c012ad40b_28 a b
example : tests check_da3c012ad40b_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十条（节选）　停车场、公共厕所、饮水服务应当免费向公众开放，有条件的服务区应当设置司机休息区。
同句分段核对义务与义务
-/
def check_da3c012ad40b_30 : Rule :=
  ⟨⟨"停车场、公共厕所、饮水服务", .duty, "免费向公众开放"⟩, ⟨"有条件的服务区", .duty, "设置司机休息区"⟩⟩
theorem rule_da3c012ad40b_30 (a b : Evidence) :
    review check_da3c012ad40b_30 a b =
      (interpret check_da3c012ad40b_30.first.mode .yes, interpret check_da3c012ad40b_30.second.mode .yes) ↔
      (a.applies check_da3c012ad40b_30.first = .yes ∧ a.occurrence check_da3c012ad40b_30.first = .yes) ∧
      (b.applies check_da3c012ad40b_30.second = .yes ∧ b.occurrence check_da3c012ad40b_30.second = .yes) :=
  review_iff check_da3c012ad40b_30 a b
example : tests check_da3c012ad40b_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十一条（节选）　改建、扩建项目应当依法依规办理用地审批手续；符合划拨用地目录的，可以申请以划拨方式使用土地。
同句分段核对义务与可选行为
-/
def check_da3c012ad40b_31 : Rule :=
  ⟨⟨"改建、扩建项目", .duty, "依法依规办理用地审批手续"⟩, ⟨"符合划拨用地目录的，", .option, "申请以划拨方式使用土地"⟩⟩
theorem rule_da3c012ad40b_31 (a b : Evidence) :
    review check_da3c012ad40b_31 a b =
      (interpret check_da3c012ad40b_31.first.mode .yes, interpret check_da3c012ad40b_31.second.mode .yes) ↔
      (a.applies check_da3c012ad40b_31.first = .yes ∧ a.occurrence check_da3c012ad40b_31.first = .yes) ∧
      (b.applies check_da3c012ad40b_31.second = .yes ∧ b.occurrence check_da3c012ad40b_31.second = .yes) :=
  review_iff check_da3c012ad40b_31 a b
example : tests check_da3c012ad40b_31 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十六条（节选）　开发区内的企业事业单位，应当遵守环境保护法律、法规的规定，污染物的排放应当符合国家或者地方排放标准。
同句分段核对义务与义务
-/
def check_5e04ada246c0_16 : Rule :=
  ⟨⟨"开发区内的企业事业单位，", .duty, "遵守环境保护法律、法规的规定"⟩, ⟨"污染物的排放", .duty, "符合国家或者地方排放标准"⟩⟩
theorem rule_5e04ada246c0_16 (a b : Evidence) :
    review check_5e04ada246c0_16 a b =
      (interpret check_5e04ada246c0_16.first.mode .yes, interpret check_5e04ada246c0_16.second.mode .yes) ↔
      (a.applies check_5e04ada246c0_16.first = .yes ∧ a.occurrence check_5e04ada246c0_16.first = .yes) ∧
      (b.applies check_5e04ada246c0_16.second = .yes ∧ b.occurrence check_5e04ada246c0_16.second = .yes) :=
  review_iff check_5e04ada246c0_16 a b
example : tests check_5e04ada246c0_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
