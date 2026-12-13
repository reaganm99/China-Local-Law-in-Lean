import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十三条（节选）　县级以上地方人民政府有关部门不得以备案、登记、注册、年检、监制、认定、认证、审定等方式，变相设定或者恢复已经明令取消、调整的行政许可事项，不得增设许可条件和环节。
并列分句核对禁止与禁止
-/
def check_db1269d466ad_43 : Rule :=
  ⟨⟨"县级以上地方人民政府有关部门", .ban, "以备案、登记、注册、年检、监制、认定、认证、审定等方式，变相设定或者恢复已经明令取消、调整的行政许可事项"⟩, ⟨"", .ban, "增设许可条件和环节"⟩⟩
theorem rule_db1269d466ad_43 (a b : Evidence) :
    review check_db1269d466ad_43 a b =
      (interpret check_db1269d466ad_43.first.mode .yes, interpret check_db1269d466ad_43.second.mode .yes) ↔
      (a.applies check_db1269d466ad_43.first = .yes ∧ a.occurrence check_db1269d466ad_43.first = .yes) ∧
      (b.applies check_db1269d466ad_43.second = .yes ∧ b.occurrence check_db1269d466ad_43.second = .yes) :=
  review_iff check_db1269d466ad_43 a b
example : tests check_db1269d466ad_43 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第二十四条（节选）　任何单位和个人有权举报农业综合开发工作中的违法违规行为，有关部门应当依法处理，并为举报人保密。
并列分句核对权利与义务
-/
def check_10687ce7411d_24 : Rule :=
  ⟨⟨"任何单位和个人", .right, "举报农业综合开发工作中的违法违规行为"⟩, ⟨"有关部门", .duty, "依法处理，并为举报人保密"⟩⟩
theorem rule_10687ce7411d_24 (a b : Evidence) :
    review check_10687ce7411d_24 a b =
      (interpret check_10687ce7411d_24.first.mode .yes, interpret check_10687ce7411d_24.second.mode .yes) ↔
      (a.applies check_10687ce7411d_24.first = .yes ∧ a.occurrence check_10687ce7411d_24.first = .yes) ∧
      (b.applies check_10687ce7411d_24.second = .yes ∧ b.occurrence check_10687ce7411d_24.second = .yes) :=
  review_iff check_10687ce7411d_24 a b
example : tests check_10687ce7411d_24 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十八条（节选）　集会、游行、示威的负责人在集会、游行、示威中，应当随时与人民警察现场负责人保持联系，负责维持集会、游行、示威队伍的秩序，防止其他人加入队伍，应当指定专人佩带统一标志，协助人民警察维持秩序。
并列分句核对义务与义务
-/
def check_222e627e9f62_18 : Rule :=
  ⟨⟨"集会、游行、示威的负责人在集会、游行、示威中，", .duty, "随时与人民警察现场负责人保持联系，负责维持集会、游行、示威队伍的秩序，防止其他人加入队伍"⟩, ⟨"", .duty, "指定专人佩带统一标志，协助人民警察维持秩序"⟩⟩
theorem rule_222e627e9f62_18 (a b : Evidence) :
    review check_222e627e9f62_18 a b =
      (interpret check_222e627e9f62_18.first.mode .yes, interpret check_222e627e9f62_18.second.mode .yes) ↔
      (a.applies check_222e627e9f62_18.first = .yes ∧ a.occurrence check_222e627e9f62_18.first = .yes) ∧
      (b.applies check_222e627e9f62_18.second = .yes ∧ b.occurrence check_222e627e9f62_18.second = .yes) :=
  review_iff check_222e627e9f62_18 a b
example : tests check_222e627e9f62_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第十五条（节选）　父母对未成年的继子女、养子女、非婚生子女，应当依法履行监护职责和抚养义务，不得歧视、虐待、伤害或者遗弃。
并列分句核对义务与禁止
-/
def check_46d6ebc11c89_15 : Rule :=
  ⟨⟨"父母对未成年的继子女、养子女、非婚生子女，", .duty, "依法履行监护职责和抚养义务"⟩, ⟨"", .ban, "歧视、虐待、伤害或者遗弃"⟩⟩
theorem rule_46d6ebc11c89_15 (a b : Evidence) :
    review check_46d6ebc11c89_15 a b =
      (interpret check_46d6ebc11c89_15.first.mode .yes, interpret check_46d6ebc11c89_15.second.mode .yes) ↔
      (a.applies check_46d6ebc11c89_15.first = .yes ∧ a.occurrence check_46d6ebc11c89_15.first = .yes) ∧
      (b.applies check_46d6ebc11c89_15.second = .yes ∧ b.occurrence check_46d6ebc11c89_15.second = .yes) :=
  review_iff check_46d6ebc11c89_15 a b
example : tests check_46d6ebc11c89_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第三十五条（节选）　气象主管机构所属的气象台站以及其他监测网络成员单位的气象观（监）测台站的站址及其设施应当保持稳定，任何单位和个人不得侵占、损毁、擅自移动。
并列分句核对义务与禁止
-/
def check_4eaed6f18972_35 : Rule :=
  ⟨⟨"气象主管机构所属的气象台站以及其他监测网络成员单位的气象观（监）测台站的站址及其设施", .duty, "保持稳定"⟩, ⟨"任何单位和个人", .ban, "侵占、损毁、擅自移动"⟩⟩
theorem rule_4eaed6f18972_35 (a b : Evidence) :
    review check_4eaed6f18972_35 a b =
      (interpret check_4eaed6f18972_35.first.mode .yes, interpret check_4eaed6f18972_35.second.mode .yes) ↔
      (a.applies check_4eaed6f18972_35.first = .yes ∧ a.occurrence check_4eaed6f18972_35.first = .yes) ∧
      (b.applies check_4eaed6f18972_35.second = .yes ∧ b.occurrence check_4eaed6f18972_35.second = .yes) :=
  review_iff check_4eaed6f18972_35 a b
example : tests check_4eaed6f18972_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
