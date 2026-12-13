import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第八条（节选）　重大文物安全事故发生后，当地人民政府应当按照重大文物安全事故防范和应急预案，组织有关部门立即实施抢救工作，并按照规定的时限和程序上报，不得隐瞒不报、谎报或者延迟报告。
并列分句核对义务与禁止
-/
def check_3c5f79f45f1b_8 : Rule :=
  ⟨⟨"重大文物安全事故发生后，当地人民政府", .duty, "按照重大文物安全事故防范和应急预案，组织有关部门立即实施抢救工作，并按照规定的时限和程序上报"⟩, ⟨"", .ban, "隐瞒不报、谎报或者延迟报告"⟩⟩
theorem rule_3c5f79f45f1b_8 (a b : Evidence) :
    review check_3c5f79f45f1b_8 a b =
      (interpret check_3c5f79f45f1b_8.first.mode .yes, interpret check_3c5f79f45f1b_8.second.mode .yes) ↔
      (a.applies check_3c5f79f45f1b_8.first = .yes ∧ a.occurrence check_3c5f79f45f1b_8.first = .yes) ∧
      (b.applies check_3c5f79f45f1b_8.second = .yes ∧ b.occurrence check_3c5f79f45f1b_8.second = .yes) :=
  review_iff check_3c5f79f45f1b_8 a b
example : tests check_3c5f79f45f1b_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二十四条（节选）　县级以上地方人民政府林业草原、粮食、卫生健康、住房城乡建设、交通运输等主管部门和供销合作社应当加强职责范围内农药安全、合理使用的技术指导，环境保护主管部门应当加强对农药使用过程中环境保护和污染防治的技术指导。
并列分句核对义务与义务
-/
def check_feb8921bf9fd_24 : Rule :=
  ⟨⟨"县级以上地方人民政府林业草原、粮食、卫生健康、住房城乡建设、交通运输等主管部门和供销合作社", .duty, "加强职责范围内农药安全、合理使用的技术指导"⟩, ⟨"环境保护主管部门", .duty, "加强对农药使用过程中环境保护和污染防治的技术指导"⟩⟩
theorem rule_feb8921bf9fd_24 (a b : Evidence) :
    review check_feb8921bf9fd_24 a b =
      (interpret check_feb8921bf9fd_24.first.mode .yes, interpret check_feb8921bf9fd_24.second.mode .yes) ↔
      (a.applies check_feb8921bf9fd_24.first = .yes ∧ a.occurrence check_feb8921bf9fd_24.first = .yes) ∧
      (b.applies check_feb8921bf9fd_24.second = .yes ∧ b.occurrence check_feb8921bf9fd_24.second = .yes) :=
  review_iff check_feb8921bf9fd_24 a b
example : tests check_feb8921bf9fd_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十一条（节选）　产生危险废物的单位，应当按照国家有关规定和生态环境保护标准要求贮存、利用、处置危险废物，不得擅自倾倒、堆放。
并列分句核对义务与禁止
-/
def check_4c3f3d7c25e8_41 : Rule :=
  ⟨⟨"产生危险废物的单位，", .duty, "按照国家有关规定和生态环境保护标准要求贮存、利用、处置危险废物"⟩, ⟨"", .ban, "擅自倾倒、堆放"⟩⟩
theorem rule_4c3f3d7c25e8_41 (a b : Evidence) :
    review check_4c3f3d7c25e8_41 a b =
      (interpret check_4c3f3d7c25e8_41.first.mode .yes, interpret check_4c3f3d7c25e8_41.second.mode .yes) ↔
      (a.applies check_4c3f3d7c25e8_41.first = .yes ∧ a.occurrence check_4c3f3d7c25e8_41.first = .yes) ∧
      (b.applies check_4c3f3d7c25e8_41.second = .yes ∧ b.occurrence check_4c3f3d7c25e8_41.second = .yes) :=
  review_iff check_4c3f3d7c25e8_41 a b
example : tests check_4c3f3d7c25e8_41 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十四条（节选）　经依法批准的城乡规划应当严格执行，未经法定程序任何单位和个人不得擅自修改。
并列分句核对义务与禁止
-/
def check_8797dac80494_64 : Rule :=
  ⟨⟨"经依法批准的城乡规划", .duty, "严格执行"⟩, ⟨"未经法定程序任何单位和个人", .ban, "擅自修改"⟩⟩
theorem rule_8797dac80494_64 (a b : Evidence) :
    review check_8797dac80494_64 a b =
      (interpret check_8797dac80494_64.first.mode .yes, interpret check_8797dac80494_64.second.mode .yes) ↔
      (a.applies check_8797dac80494_64.first = .yes ∧ a.occurrence check_8797dac80494_64.first = .yes) ∧
      (b.applies check_8797dac80494_64.second = .yes ∧ b.occurrence check_8797dac80494_64.second = .yes) :=
  review_iff check_8797dac80494_64 a b
example : tests check_8797dac80494_64 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第三十九条（节选）　县级以上地方人民政府应当按照有关规定为开发区各类人才在落户、住房、医疗等方面提供便利，开发区管理机构应当做好人才一站式服务保障。
并列分句核对义务与义务
-/
def check_5a1f24bec953_39 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "按照有关规定为开发区各类人才在落户、住房、医疗等方面提供便利"⟩, ⟨"开发区管理机构", .duty, "做好人才一站式服务保障"⟩⟩
theorem rule_5a1f24bec953_39 (a b : Evidence) :
    review check_5a1f24bec953_39 a b =
      (interpret check_5a1f24bec953_39.first.mode .yes, interpret check_5a1f24bec953_39.second.mode .yes) ↔
      (a.applies check_5a1f24bec953_39.first = .yes ∧ a.occurrence check_5a1f24bec953_39.first = .yes) ∧
      (b.applies check_5a1f24bec953_39.second = .yes ∧ b.occurrence check_5a1f24bec953_39.second = .yes) :=
  review_iff check_5a1f24bec953_39 a b
example : tests check_5a1f24bec953_39 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第八条（节选）　普通高等学校应当按照职责落实征兵各项工作，其负责征兵工作的机构应当协助兵役机关办理征兵工作有关事项。
并列分句核对义务与义务
-/
def check_426e0aff018a_8 : Rule :=
  ⟨⟨"普通高等学校", .duty, "按照职责落实征兵各项工作"⟩, ⟨"其负责征兵工作的机构", .duty, "协助兵役机关办理征兵工作有关事项"⟩⟩
theorem rule_426e0aff018a_8 (a b : Evidence) :
    review check_426e0aff018a_8 a b =
      (interpret check_426e0aff018a_8.first.mode .yes, interpret check_426e0aff018a_8.second.mode .yes) ↔
      (a.applies check_426e0aff018a_8.first = .yes ∧ a.occurrence check_426e0aff018a_8.first = .yes) ∧
      (b.applies check_426e0aff018a_8.second = .yes ∧ b.occurrence check_426e0aff018a_8.second = .yes) :=
  review_iff check_426e0aff018a_8 a b
example : tests check_426e0aff018a_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第七条（节选）　不具备涉案财物价格鉴证资质的机构，不得从事涉案财物价格鉴证，办案机关不得委托没有涉案财物价格鉴证资质的机构进行涉案财物价格鉴证。
并列分句核对禁止与禁止
-/
def check_c5d6f5f885ee_7 : Rule :=
  ⟨⟨"不具备涉案财物价格鉴证资质的机构，", .ban, "从事涉案财物价格鉴证"⟩, ⟨"办案机关", .ban, "委托没有涉案财物价格鉴证资质的机构进行涉案财物价格鉴证"⟩⟩
theorem rule_c5d6f5f885ee_7 (a b : Evidence) :
    review check_c5d6f5f885ee_7 a b =
      (interpret check_c5d6f5f885ee_7.first.mode .yes, interpret check_c5d6f5f885ee_7.second.mode .yes) ↔
      (a.applies check_c5d6f5f885ee_7.first = .yes ∧ a.occurrence check_c5d6f5f885ee_7.first = .yes) ∧
      (b.applies check_c5d6f5f885ee_7.second = .yes ∧ b.occurrence check_c5d6f5f885ee_7.second = .yes) :=
  review_iff check_c5d6f5f885ee_7 a b
example : tests check_c5d6f5f885ee_7 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
