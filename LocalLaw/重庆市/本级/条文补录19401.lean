import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十七条（节选）　全民健身设施包括公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织等单位内部的体育设施等用于全民健身活动的建筑（构）物、场地和设备。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_324ff434fc20_17 : Rule := ⟨"全民健身设施", "公共体育设施和学校体育设施、居民住宅区的体育设施、经营性体育设施以及国家机关、企业事业单位和其他组织等单位内部的体育设施等用于全民健身活动的建筑（构）物、场地和设备"⟩
def included_324ff434fc20_17 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_324ff434fc20_17.term = .yes ∧
  r.description check_324ff434fc20_17.meaning = .yes
theorem rule_324ff434fc20_17 (r : Review) (h : included_324ff434fc20_17 r) :
    assess check_324ff434fc20_17 r = .conflict ↔ r.usage check_324ff434fc20_17.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_324ff434fc20_17 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_324ff434fc20_17 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第四十二条（节选）　考试工作人员，是指教育行政部门和教育考试机构工作人员以及遴选参加国家教育考试工作的命题、监印、监考、巡考、督考、评卷、统分人员，试卷运送、保管、保密人员。
条内完整释义与用语一致性
-/
def check_dcc49163d979_42 : Rule :=
  ⟨"考试工作人员", "教育行政部门和教育考试机构工作人员以及遴选参加国家教育考试工作的命题、监印、监考、巡考、督考、评卷、统分人员，试卷运送、保管、保密人员"⟩
theorem rule_dcc49163d979_42 (e : Review) :
    assess check_dcc49163d979_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dcc49163d979_42.term = .yes ∧
      ((e.description check_dcc49163d979_42.meaning = .yes ∧ e.usage check_dcc49163d979_42.term = .no) ∨
       (e.description check_dcc49163d979_42.meaning = .no ∧ e.usage check_dcc49163d979_42.term = .yes)) :=
  conflict_iff check_dcc49163d979_42 e
example : tests check_dcc49163d979_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十三条（节选）　本条例所称法规案，包括制定、修改、废止法规的议案。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6e1533977beb_83 : Rule := ⟨"法规案", "制定、修改、废止法规的议案"⟩
def included_6e1533977beb_83 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6e1533977beb_83.term = .yes ∧
  r.description check_6e1533977beb_83.meaning = .yes
theorem rule_6e1533977beb_83 (r : Review) (h : included_6e1533977beb_83 r) :
    assess check_6e1533977beb_83 r = .conflict ↔ r.usage check_6e1533977beb_83.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6e1533977beb_83 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6e1533977beb_83 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十五条（节选）　建筑工程项目，是指居住、商业、办公、文化、娱乐、教育、科研、医疗、工业、仓储等性质的房屋工程以及停车楼（库），机场、港口、轨道交通、公交站场、长途客运站中的航站楼、航运楼、站房等房屋工程。
条内完整释义与用语一致性
-/
def check_be7bfb6ca5d0_45 : Rule :=
  ⟨"建筑工程项目", "居住、商业、办公、文化、娱乐、教育、科研、医疗、工业、仓储等性质的房屋工程以及停车楼（库），机场、港口、轨道交通、公交站场、长途客运站中的航站楼、航运楼、站房等房屋工程"⟩
theorem rule_be7bfb6ca5d0_45 (e : Review) :
    assess check_be7bfb6ca5d0_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_be7bfb6ca5d0_45.term = .yes ∧
      ((e.description check_be7bfb6ca5d0_45.meaning = .yes ∧ e.usage check_be7bfb6ca5d0_45.term = .no) ∨
       (e.description check_be7bfb6ca5d0_45.meaning = .no ∧ e.usage check_be7bfb6ca5d0_45.term = .yes)) :=
  conflict_iff check_be7bfb6ca5d0_45 e
example : tests check_be7bfb6ca5d0_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五十三条（节选）　本办法所称近亲属，包括配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5dc78122069b_53 : Rule := ⟨"近亲属", "配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
def included_5dc78122069b_53 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5dc78122069b_53.term = .yes ∧
  r.description check_5dc78122069b_53.meaning = .yes
theorem rule_5dc78122069b_53 (r : Review) (h : included_5dc78122069b_53 r) :
    assess check_5dc78122069b_53 r = .conflict ↔ r.usage check_5dc78122069b_53.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5dc78122069b_53 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5dc78122069b_53 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十五条（节选）　本办法所称近亲属，包括配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8932e57a0540_55 : Rule := ⟨"近亲属", "配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女"⟩
def included_8932e57a0540_55 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8932e57a0540_55.term = .yes ∧
  r.description check_8932e57a0540_55.meaning = .yes
theorem rule_8932e57a0540_55 (r : Review) (h : included_8932e57a0540_55 r) :
    assess check_8932e57a0540_55 r = .conflict ↔ r.usage check_8932e57a0540_55.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8932e57a0540_55 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8932e57a0540_55 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十五条（节选）　计算机信息媒体，是指可存储、携带计算机程序、数据和信息的计算机硬磁盘、软磁盘、光盘、磁卡、磁带、纸带、卡片、打印纸等。
条内完整释义与用语一致性
-/
def check_8424cf1e4166_25 : Rule :=
  ⟨"计算机信息媒体", "可存储、携带计算机程序、数据和信息的计算机硬磁盘、软磁盘、光盘、磁卡、磁带、纸带、卡片、打印纸等"⟩
theorem rule_8424cf1e4166_25 (e : Review) :
    assess check_8424cf1e4166_25 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8424cf1e4166_25.term = .yes ∧
      ((e.description check_8424cf1e4166_25.meaning = .yes ∧ e.usage check_8424cf1e4166_25.term = .no) ∨
       (e.description check_8424cf1e4166_25.meaning = .no ∧ e.usage check_8424cf1e4166_25.term = .yes)) :=
  conflict_iff check_8424cf1e4166_25 e
example : tests check_8424cf1e4166_25 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
