import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十五条（节选）　村民委员会应当加强对村庄基础设施、公共设施的管理，保证正常使用，任何单位和个人不得擅自占用或者损毁。
并列分句核对义务与禁止
-/
def check_8cf4d2f42fa4_45 : Rule :=
  ⟨⟨"村民委员会", .duty, "加强对村庄基础设施、公共设施的管理，保证正常使用"⟩, ⟨"任何单位和个人", .ban, "擅自占用或者损毁"⟩⟩
theorem rule_8cf4d2f42fa4_45 (a b : Evidence) :
    review check_8cf4d2f42fa4_45 a b =
      (interpret check_8cf4d2f42fa4_45.first.mode .yes, interpret check_8cf4d2f42fa4_45.second.mode .yes) ↔
      (a.applies check_8cf4d2f42fa4_45.first = .yes ∧ a.occurrence check_8cf4d2f42fa4_45.first = .yes) ∧
      (b.applies check_8cf4d2f42fa4_45.second = .yes ∧ b.occurrence check_8cf4d2f42fa4_45.second = .yes) :=
  review_iff check_8cf4d2f42fa4_45 a b
example : tests check_8cf4d2f42fa4_45 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十二条（节选）　人力资源服务机构在业务活动中获取的相关信息，应当采取措施予以保密，不得泄露、违法使用所知悉的商业秘密和个人信息。
并列分句核对义务与禁止
-/
def check_0d5e7ec4a0ea_32 : Rule :=
  ⟨⟨"人力资源服务机构在业务活动中获取的相关信息，", .duty, "采取措施予以保密"⟩, ⟨"", .ban, "泄露、违法使用所知悉的商业秘密和个人信息"⟩⟩
theorem rule_0d5e7ec4a0ea_32 (a b : Evidence) :
    review check_0d5e7ec4a0ea_32 a b =
      (interpret check_0d5e7ec4a0ea_32.first.mode .yes, interpret check_0d5e7ec4a0ea_32.second.mode .yes) ↔
      (a.applies check_0d5e7ec4a0ea_32.first = .yes ∧ a.occurrence check_0d5e7ec4a0ea_32.first = .yes) ∧
      (b.applies check_0d5e7ec4a0ea_32.second = .yes ∧ b.occurrence check_0d5e7ec4a0ea_32.second = .yes) :=
  review_iff check_0d5e7ec4a0ea_32 a b
example : tests check_0d5e7ec4a0ea_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第四十五条（节选）　公安机关应当依照法律和本条例规定履行管理职责，及时查处人力资源市场的违法犯罪行为，人力资源社会保障行政部门应当予以配合。
并列分句核对义务与义务
-/
def check_0d5e7ec4a0ea_45 : Rule :=
  ⟨⟨"公安机关", .duty, "依照法律和本条例规定履行管理职责，及时查处人力资源市场的违法犯罪行为"⟩, ⟨"人力资源社会保障行政部门", .duty, "予以配合"⟩⟩
theorem rule_0d5e7ec4a0ea_45 (a b : Evidence) :
    review check_0d5e7ec4a0ea_45 a b =
      (interpret check_0d5e7ec4a0ea_45.first.mode .yes, interpret check_0d5e7ec4a0ea_45.second.mode .yes) ↔
      (a.applies check_0d5e7ec4a0ea_45.first = .yes ∧ a.occurrence check_0d5e7ec4a0ea_45.first = .yes) ∧
      (b.applies check_0d5e7ec4a0ea_45.second = .yes ∧ b.occurrence check_0d5e7ec4a0ea_45.second = .yes) :=
  review_iff check_0d5e7ec4a0ea_45 a b
example : tests check_0d5e7ec4a0ea_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十三条（节选）　〔代表保护〕职工代表履行职责受法律保护，任何组织和个人不得阻挠或者打击报复，非因法定事由企业不得单方面解除职工代表劳动合同。
并列分句核对禁止与禁止
-/
def check_e69b71c6de7d_23 : Rule :=
  ⟨⟨"〔代表保护〕职工代表履行职责受法律保护，任何组织和个人", .ban, "阻挠或者打击报复"⟩, ⟨"非因法定事由企业", .ban, "单方面解除职工代表劳动合同"⟩⟩
theorem rule_e69b71c6de7d_23 (a b : Evidence) :
    review check_e69b71c6de7d_23 a b =
      (interpret check_e69b71c6de7d_23.first.mode .yes, interpret check_e69b71c6de7d_23.second.mode .yes) ↔
      (a.applies check_e69b71c6de7d_23.first = .yes ∧ a.occurrence check_e69b71c6de7d_23.first = .yes) ∧
      (b.applies check_e69b71c6de7d_23.second = .yes ∧ b.occurrence check_e69b71c6de7d_23.second = .yes) :=
  review_iff check_e69b71c6de7d_23 a b
example : tests check_e69b71c6de7d_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十三条（节选）　地下水监测应当按照国家监测技术规范要求进行，保证监测数据真实、准确、完整和及时传输，不得毁损、隐匿、伪造、涂改地下水监测原始数据资料。
并列分句核对义务与禁止
-/
def check_5cbe3c1717c0_43 : Rule :=
  ⟨⟨"地下水监测", .duty, "按照国家监测技术规范要求进行，保证监测数据真实、准确、完整和及时传输"⟩, ⟨"", .ban, "毁损、隐匿、伪造、涂改地下水监测原始数据资料"⟩⟩
theorem rule_5cbe3c1717c0_43 (a b : Evidence) :
    review check_5cbe3c1717c0_43 a b =
      (interpret check_5cbe3c1717c0_43.first.mode .yes, interpret check_5cbe3c1717c0_43.second.mode .yes) ↔
      (a.applies check_5cbe3c1717c0_43.first = .yes ∧ a.occurrence check_5cbe3c1717c0_43.first = .yes) ∧
      (b.applies check_5cbe3c1717c0_43.second = .yes ∧ b.occurrence check_5cbe3c1717c0_43.second = .yes) :=
  review_iff check_5cbe3c1717c0_43 a b
example : tests check_5cbe3c1717c0_43 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当依法履行监护和教育责任，尊重未成年人的人格尊严，不得以虐待、讥讽、辱骂、恐吓、殴打等行为实施家庭教育。
并列分句核对义务与禁止
-/
def check_46d9e6c60d7d_15 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人", .duty, "依法履行监护和教育责任，尊重未成年人的人格尊严"⟩, ⟨"", .ban, "以虐待、讥讽、辱骂、恐吓、殴打等行为实施家庭教育"⟩⟩
theorem rule_46d9e6c60d7d_15 (a b : Evidence) :
    review check_46d9e6c60d7d_15 a b =
      (interpret check_46d9e6c60d7d_15.first.mode .yes, interpret check_46d9e6c60d7d_15.second.mode .yes) ↔
      (a.applies check_46d9e6c60d7d_15.first = .yes ∧ a.occurrence check_46d9e6c60d7d_15.first = .yes) ∧
      (b.applies check_46d9e6c60d7d_15.second = .yes ∧ b.occurrence check_46d9e6c60d7d_15.second = .yes) :=
  review_iff check_46d9e6c60d7d_15 a b
example : tests check_46d9e6c60d7d_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当为未成年人提供安全的家庭生活环境，及时排除安全隐患，不得实施可能危及未成年人安全的行为。
并列分句核对义务与禁止
-/
def check_22c5cd8c48b6_10 : Rule :=
  ⟨⟨"未成年人的父母或者其他监护人", .duty, "为未成年人提供安全的家庭生活环境，及时排除安全隐患"⟩, ⟨"", .ban, "实施可能危及未成年人安全的行为"⟩⟩
theorem rule_22c5cd8c48b6_10 (a b : Evidence) :
    review check_22c5cd8c48b6_10 a b =
      (interpret check_22c5cd8c48b6_10.first.mode .yes, interpret check_22c5cd8c48b6_10.second.mode .yes) ↔
      (a.applies check_22c5cd8c48b6_10.first = .yes ∧ a.occurrence check_22c5cd8c48b6_10.first = .yes) ∧
      (b.applies check_22c5cd8c48b6_10.second = .yes ∧ b.occurrence check_22c5cd8c48b6_10.second = .yes) :=
  review_iff check_22c5cd8c48b6_10 a b
example : tests check_22c5cd8c48b6_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十一条（节选）　游艺娱乐场所设置的电子游戏设备，除国家法定节假日外，不得向未成年人提供，经营者应当在入口处显著位置设置未成年人禁入、限入标志，注明举报电话；
并列分句核对禁止与义务
-/
def check_22c5cd8c48b6_31 : Rule :=
  ⟨⟨"游艺娱乐场所设置的电子游戏设备，除国家法定节假日外，", .ban, "向未成年人提供"⟩, ⟨"经营者", .duty, "在入口处显著位置设置未成年人禁入、限入标志，注明举报电话"⟩⟩
theorem rule_22c5cd8c48b6_31 (a b : Evidence) :
    review check_22c5cd8c48b6_31 a b =
      (interpret check_22c5cd8c48b6_31.first.mode .yes, interpret check_22c5cd8c48b6_31.second.mode .yes) ↔
      (a.applies check_22c5cd8c48b6_31.first = .yes ∧ a.occurrence check_22c5cd8c48b6_31.first = .yes) ∧
      (b.applies check_22c5cd8c48b6_31.second = .yes ∧ b.occurrence check_22c5cd8c48b6_31.second = .yes) :=
  review_iff check_22c5cd8c48b6_31 a b
example : tests check_22c5cd8c48b6_31 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十三条（节选）　辅警不得利用工作之便谋取不正当利益，不得从事同履行职责相关的营利性活动以及其他违法违规活动。
并列分句核对禁止与禁止
-/
def check_e4fbd3fe73ca_23 : Rule :=
  ⟨⟨"辅警", .ban, "利用工作之便谋取不正当利益"⟩, ⟨"", .ban, "从事同履行职责相关的营利性活动以及其他违法违规活动"⟩⟩
theorem rule_e4fbd3fe73ca_23 (a b : Evidence) :
    review check_e4fbd3fe73ca_23 a b =
      (interpret check_e4fbd3fe73ca_23.first.mode .yes, interpret check_e4fbd3fe73ca_23.second.mode .yes) ↔
      (a.applies check_e4fbd3fe73ca_23.first = .yes ∧ a.occurrence check_e4fbd3fe73ca_23.first = .yes) ∧
      (b.applies check_e4fbd3fe73ca_23.second = .yes ∧ b.occurrence check_e4fbd3fe73ca_23.second = .yes) :=
  review_iff check_e4fbd3fe73ca_23 a b
example : tests check_e4fbd3fe73ca_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
