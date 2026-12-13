import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_e2c60e2ae236_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_e2c60e2ae236_4 (e : Evidence) :
    review check_e2c60e2ae236_4 e = .fulfilled ∨ review check_e2c60e2ae236_4 e = .exercised ∨
      review check_e2c60e2ae236_4 e = .prohibited ↔ occurred check_e2c60e2ae236_4 e :=
  event_iff check_e2c60e2ae236_4 e
example : tests check_e2c60e2ae236_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十七条（节选）　古桂花树保护实行生态环境损害责任终身追责制，古桂花树保护情况应当纳入领导干部自然资源资产离任审计的内容。
正向行为及其限定核对
-/
def check_1d395759dc42_17 : Rule :=
  ⟨"古桂花树保护实行生态环境损害责任终身追责制，古桂花树保护情况", .duty, none, "纳入", "领导干部自然资源资产离任审计的内容"⟩
theorem rule_1d395759dc42_17 (e : Evidence) :
    review check_1d395759dc42_17 e = .fulfilled ∨ review check_1d395759dc42_17 e = .exercised ∨
      review check_1d395759dc42_17 e = .prohibited ↔ occurred check_1d395759dc42_17 e :=
  event_iff check_1d395759dc42_17 e
example : tests check_1d395759dc42_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十四条（节选）　开采地热资源应当依法取得取水许可证和采矿许可证。
正向行为及其限定核对
-/
def check_78057e6cea68_14 : Rule :=
  ⟨"开采地热资源", .duty, (some "依法"), "取得", "取水许可证和采矿许可证"⟩
theorem rule_78057e6cea68_14 (e : Evidence) :
    review check_78057e6cea68_14 e = .fulfilled ∨ review check_78057e6cea68_14 e = .exercised ∨
      review check_78057e6cea68_14 e = .prohibited ↔ occurred check_78057e6cea68_14 e :=
  event_iff check_78057e6cea68_14 e
example : tests check_78057e6cea68_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十三条（节选）　开发利用地热资源应当采用先进设备和工艺，
正向行为及其限定核对
-/
def check_78057e6cea68_23 : Rule :=
  ⟨"开发利用地热资源", .duty, none, "采用", "先进设备和工艺"⟩
theorem rule_78057e6cea68_23 (e : Evidence) :
    review check_78057e6cea68_23 e = .fulfilled ∨ review check_78057e6cea68_23 e = .exercised ∨
      review check_78057e6cea68_23 e = .prohibited ↔ occurred check_78057e6cea68_23 e :=
  event_iff check_78057e6cea68_23 e
example : tests check_78057e6cea68_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十六条（节选）　禁止利用渗井、渗坑、裂隙、溶洞或者无防止渗漏措施的沟渠、坑塘等排放、输送和存贮地热污水。
禁止行为与对象同案核对
-/
def check_78057e6cea68_26 : Rule :=
  ⟨"", .ban, none, "利用", "渗井、渗坑、裂隙、溶洞或者无防止渗漏措施的沟渠、坑塘等排放、输送和存贮地热污水"⟩
theorem rule_78057e6cea68_26 (e : Evidence) :
    review check_78057e6cea68_26 e = .fulfilled ∨ review check_78057e6cea68_26 e = .exercised ∨
      review check_78057e6cea68_26 e = .prohibited ↔ occurred check_78057e6cea68_26 e :=
  event_iff check_78057e6cea68_26 e
example : tests check_78057e6cea68_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
