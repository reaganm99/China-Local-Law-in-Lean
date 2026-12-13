import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十五条（节选）　省人民政府有关部门、片区所在设区的市人民政府有关部门推进自贸试验区改革创新工作的情况，纳入政府绩效管理。
制度和政策行动的记录与成效分核
-/
def check_8238a70eabf2_15 : Rule :=
  ⟨"省人民政府有关部门、片区所在设区的市人民政府有关部门", ["推进"], "自贸试验区改革创新工作的情况，纳入政府绩效管理"⟩
theorem rule_8238a70eabf2_15 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_15 e).1 = .recorded ↔
      check_8238a70eabf2_15.verbs ≠ [] ∧ e.scope check_8238a70eabf2_15.context = .yes ∧
      e.sameSubject check_8238a70eabf2_15.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_15.verbs, e.measure v check_8238a70eabf2_15.subject = .yes) ∧
    review check_8238a70eabf2_15 {e with outcome := f} = ((review check_8238a70eabf2_15 e).1, f check_8238a70eabf2_15.subject) :=
  ⟨recorded_iff check_8238a70eabf2_15 e, outcome_independent check_8238a70eabf2_15 e f⟩
example : tests check_8238a70eabf2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十六条（节选）　加强自贸试验区航运产业集聚区的发展，创新具有国际竞争力的航运发展制度和运作模式。
制度和政策行动的记录与成效分核
-/
def check_8238a70eabf2_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "自贸试验区航运产业集聚区的发展，创新具有国际竞争力的航运发展制度和运作模式"⟩
theorem rule_8238a70eabf2_26 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_26 e).1 = .recorded ↔
      check_8238a70eabf2_26.verbs ≠ [] ∧ e.scope check_8238a70eabf2_26.context = .yes ∧
      e.sameSubject check_8238a70eabf2_26.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_26.verbs, e.measure v check_8238a70eabf2_26.subject = .yes) ∧
    review check_8238a70eabf2_26 {e with outcome := f} = ((review check_8238a70eabf2_26 e).1, f check_8238a70eabf2_26.subject) :=
  ⟨recorded_iff check_8238a70eabf2_26 e, outcome_independent check_8238a70eabf2_26 e f⟩
example : tests check_8238a70eabf2_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十三条（节选）　推动自贸试验区将台胞证号纳入公民统一社会信用代码管理体系进行服务，为台胞提供医疗保险、养老保险等社会保障方面的便利，支持台湾地区人才在自贸试验区学习、就业、创业和居住。
制度和政策行动的记录与成效分核
-/
def check_8238a70eabf2_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "自贸试验区将台胞证号纳入公民统一社会信用代码管理体系进行服务，为台胞提供医疗保险、养老保险等社会保障方面的便利，支持台湾地区人才在自贸试验区学习、就业、创业和居住"⟩
theorem rule_8238a70eabf2_43 (e : Evidence) (f : String → Fact) :
    ((review check_8238a70eabf2_43 e).1 = .recorded ↔
      check_8238a70eabf2_43.verbs ≠ [] ∧ e.scope check_8238a70eabf2_43.context = .yes ∧
      e.sameSubject check_8238a70eabf2_43.subject = .yes ∧
      ∀ v ∈ check_8238a70eabf2_43.verbs, e.measure v check_8238a70eabf2_43.subject = .yes) ∧
    review check_8238a70eabf2_43 {e with outcome := f} = ((review check_8238a70eabf2_43 e).1, f check_8238a70eabf2_43.subject) :=
  ⟨recorded_iff check_8238a70eabf2_43 e, outcome_independent check_8238a70eabf2_43 e f⟩
example : tests check_8238a70eabf2_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第六条（节选）　保护区内的渔业生产，实行许可证制度。
制度和政策行动的记录与成效分核
-/
def check_2b5ab6ebacc1_6 : Rule :=
  ⟨"保护区内的渔业生产，", ["实行"], "许可证制度"⟩
theorem rule_2b5ab6ebacc1_6 (e : Evidence) (f : String → Fact) :
    ((review check_2b5ab6ebacc1_6 e).1 = .recorded ↔
      check_2b5ab6ebacc1_6.verbs ≠ [] ∧ e.scope check_2b5ab6ebacc1_6.context = .yes ∧
      e.sameSubject check_2b5ab6ebacc1_6.subject = .yes ∧
      ∀ v ∈ check_2b5ab6ebacc1_6.verbs, e.measure v check_2b5ab6ebacc1_6.subject = .yes) ∧
    review check_2b5ab6ebacc1_6 {e with outcome := f} = ((review check_2b5ab6ebacc1_6 e).1, f check_2b5ab6ebacc1_6.subject) :=
  ⟨recorded_iff check_2b5ab6ebacc1_6 e, outcome_independent check_2b5ab6ebacc1_6 e f⟩
example : tests check_2b5ab6ebacc1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十八条（节选）　引进台湾地区和其他境外优质的教育资源，开展合作办学、科研，探索建立境内外教育合作发展新模式。
制度和政策行动的记录与成效分核
-/
def check_f566009be44a_48 : Rule :=
  ⟨"引进台湾地区和其他境外优质的教育资源，", ["开展"], "合作办学、科研，探索建立境内外教育合作发展新模式"⟩
theorem rule_f566009be44a_48 (e : Evidence) (f : String → Fact) :
    ((review check_f566009be44a_48 e).1 = .recorded ↔
      check_f566009be44a_48.verbs ≠ [] ∧ e.scope check_f566009be44a_48.context = .yes ∧
      e.sameSubject check_f566009be44a_48.subject = .yes ∧
      ∀ v ∈ check_f566009be44a_48.verbs, e.measure v check_f566009be44a_48.subject = .yes) ∧
    review check_f566009be44a_48 {e with outcome := f} = ((review check_f566009be44a_48 e).1, f check_f566009be44a_48.subject) :=
  ⟨recorded_iff check_f566009be44a_48 e, outcome_independent check_f566009be44a_48 e f⟩
example : tests check_f566009be44a_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十五条（节选）　建立健全义务教育质量保障体系、监测评价体系和教学研究指导体系，对学校、教师开展素质教育情况进行检查、评估、监测和考核，推进素质教育的实施。
制度和政策行动的记录与成效分核
-/
def check_6d460a97e7f6_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "义务教育质量保障体系、监测评价体系和教学研究指导体系，对学校、教师开展素质教育情况进行检查、评估、监测和考核，推进素质教育的实施"⟩
theorem rule_6d460a97e7f6_35 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_35 e).1 = .recorded ↔
      check_6d460a97e7f6_35.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_35.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_35.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_35.verbs, e.measure v check_6d460a97e7f6_35.subject = .yes) ∧
    review check_6d460a97e7f6_35 {e with outcome := f} = ((review check_6d460a97e7f6_35 e).1, f check_6d460a97e7f6_35.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_35 e, outcome_independent check_6d460a97e7f6_35 e f⟩
example : tests check_6d460a97e7f6_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十九条（节选）　学校将美育融入教育教学全过程，加强音乐、美术、书法课堂教学；
制度和政策行动的记录与成效分核
-/
def check_6d460a97e7f6_39 : Rule :=
  ⟨"学校将美育融入教育教学全过程，", ["加强"], "音乐、美术、书法课堂教学"⟩
theorem rule_6d460a97e7f6_39 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_39 e).1 = .recorded ↔
      check_6d460a97e7f6_39.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_39.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_39.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_39.verbs, e.measure v check_6d460a97e7f6_39.subject = .yes) ∧
    review check_6d460a97e7f6_39 {e with outcome := f} = ((review check_6d460a97e7f6_39 e).1, f check_6d460a97e7f6_39.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_39 e, outcome_independent check_6d460a97e7f6_39 e f⟩
example : tests check_6d460a97e7f6_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十六条（节选）　学生父母或者其他法定监护人履行家庭教育职责，配合、监督学校开展教育教学，促进学生全面、健康发展。
制度和政策行动的记录与成效分核
-/
def check_6d460a97e7f6_46 : Rule :=
  ⟨"学生父母或者其他法定监护人履行家庭教育职责，配合、监督学校", ["开展"], "教育教学，促进学生全面、健康发展"⟩
theorem rule_6d460a97e7f6_46 (e : Evidence) (f : String → Fact) :
    ((review check_6d460a97e7f6_46 e).1 = .recorded ↔
      check_6d460a97e7f6_46.verbs ≠ [] ∧ e.scope check_6d460a97e7f6_46.context = .yes ∧
      e.sameSubject check_6d460a97e7f6_46.subject = .yes ∧
      ∀ v ∈ check_6d460a97e7f6_46.verbs, e.measure v check_6d460a97e7f6_46.subject = .yes) ∧
    review check_6d460a97e7f6_46 {e with outcome := f} = ((review check_6d460a97e7f6_46 e).1, f check_6d460a97e7f6_46.subject) :=
  ⟨recorded_iff check_6d460a97e7f6_46 e, outcome_independent check_6d460a97e7f6_46 e f⟩
example : tests check_6d460a97e7f6_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十八条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_4a0f2003a56d_18 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_4a0f2003a56d_18 (e : Evidence) (f : String → Fact) :
    ((review check_4a0f2003a56d_18 e).1 = .recorded ↔
      check_4a0f2003a56d_18.verbs ≠ [] ∧ e.scope check_4a0f2003a56d_18.context = .yes ∧
      e.sameSubject check_4a0f2003a56d_18.subject = .yes ∧
      ∀ v ∈ check_4a0f2003a56d_18.verbs, e.measure v check_4a0f2003a56d_18.subject = .yes) ∧
    review check_4a0f2003a56d_18 {e with outcome := f} = ((review check_4a0f2003a56d_18 e).1, f check_4a0f2003a56d_18.subject) :=
  ⟨recorded_iff check_4a0f2003a56d_18 e, outcome_independent check_4a0f2003a56d_18 e f⟩
example : tests check_4a0f2003a56d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十六条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_5c39907991c8_26 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_5c39907991c8_26 (e : Evidence) (f : String → Fact) :
    ((review check_5c39907991c8_26 e).1 = .recorded ↔
      check_5c39907991c8_26.verbs ≠ [] ∧ e.scope check_5c39907991c8_26.context = .yes ∧
      e.sameSubject check_5c39907991c8_26.subject = .yes ∧
      ∀ v ∈ check_5c39907991c8_26.verbs, e.measure v check_5c39907991c8_26.subject = .yes) ∧
    review check_5c39907991c8_26 {e with outcome := f} = ((review check_5c39907991c8_26 e).1, f check_5c39907991c8_26.subject) :=
  ⟨recorded_iff check_5c39907991c8_26 e, outcome_independent check_5c39907991c8_26 e f⟩
example : tests check_5c39907991c8_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第九条（节选）　省人民政府标准化主管部门依托两岸标准共通服务平台，开展两岸标准共通研究、标准技术科学研究合作、标准项目研制与实施、标准信息交流、标准化试点建设等工作。
制度和政策行动的记录与成效分核
-/
def check_2447ad7fab9c_9 : Rule :=
  ⟨"省人民政府标准化主管部门依托两岸标准共通服务平台，", ["开展"], "两岸标准共通研究、标准技术科学研究合作、标准项目研制与实施、标准信息交流、标准化试点建设等工作"⟩
theorem rule_2447ad7fab9c_9 (e : Evidence) (f : String → Fact) :
    ((review check_2447ad7fab9c_9 e).1 = .recorded ↔
      check_2447ad7fab9c_9.verbs ≠ [] ∧ e.scope check_2447ad7fab9c_9.context = .yes ∧
      e.sameSubject check_2447ad7fab9c_9.subject = .yes ∧
      ∀ v ∈ check_2447ad7fab9c_9.verbs, e.measure v check_2447ad7fab9c_9.subject = .yes) ∧
    review check_2447ad7fab9c_9 {e with outcome := f} = ((review check_2447ad7fab9c_9 e).1, f check_2447ad7fab9c_9.subject) :=
  ⟨recorded_iff check_2447ad7fab9c_9 e, outcome_independent check_2447ad7fab9c_9 e f⟩
example : tests check_2447ad7fab9c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第二十条（节选）　民营企业开展科技成果转化活动，在立项、贷款、奖励等方面享受与国有企业同等待遇。
制度和政策行动的记录与成效分核
-/
def check_36b1793e431f_20 : Rule :=
  ⟨"民营企业", ["开展"], "科技成果转化活动，在立项、贷款、奖励等方面享受与国有企业同等待遇"⟩
theorem rule_36b1793e431f_20 (e : Evidence) (f : String → Fact) :
    ((review check_36b1793e431f_20 e).1 = .recorded ↔
      check_36b1793e431f_20.verbs ≠ [] ∧ e.scope check_36b1793e431f_20.context = .yes ∧
      e.sameSubject check_36b1793e431f_20.subject = .yes ∧
      ∀ v ∈ check_36b1793e431f_20.verbs, e.measure v check_36b1793e431f_20.subject = .yes) ∧
    review check_36b1793e431f_20 {e with outcome := f} = ((review check_36b1793e431f_20 e).1, f check_36b1793e431f_20.subject) :=
  ⟨recorded_iff check_36b1793e431f_20 e, outcome_independent check_36b1793e431f_20 e f⟩
example : tests check_36b1793e431f_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第四条（节选）　大力宣传革命老区的光荣历史，加强红色文化建设，弘扬革命老区的优良传统，营造全社会关心、支持革命老区发展的良好氛围。
制度和政策行动的记录与成效分核
-/
def check_c2f246ebaae2_4 : Rule :=
  ⟨"大力宣传革命老区的光荣历史，", ["加强"], "红色文化建设，弘扬革命老区的优良传统，营造全社会关心、支持革命老区发展的良好氛围"⟩
theorem rule_c2f246ebaae2_4 (e : Evidence) (f : String → Fact) :
    ((review check_c2f246ebaae2_4 e).1 = .recorded ↔
      check_c2f246ebaae2_4.verbs ≠ [] ∧ e.scope check_c2f246ebaae2_4.context = .yes ∧
      e.sameSubject check_c2f246ebaae2_4.subject = .yes ∧
      ∀ v ∈ check_c2f246ebaae2_4.verbs, e.measure v check_c2f246ebaae2_4.subject = .yes) ∧
    review check_c2f246ebaae2_4 {e with outcome := f} = ((review check_c2f246ebaae2_4 e).1, f check_c2f246ebaae2_4.subject) :=
  ⟨recorded_iff check_c2f246ebaae2_4 e, outcome_independent check_c2f246ebaae2_4 e f⟩
example : tests check_c2f246ebaae2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第七条（节选）　华侨投资享受本省鼓励外商投资的一切优惠待遇。
制度和政策行动的记录与成效分核
-/
def check_00e72ec6a4c3_7 : Rule :=
  ⟨"华侨投资享受本省", ["鼓励"], "外商投资的一切优惠待遇"⟩
theorem rule_00e72ec6a4c3_7 (e : Evidence) (f : String → Fact) :
    ((review check_00e72ec6a4c3_7 e).1 = .recorded ↔
      check_00e72ec6a4c3_7.verbs ≠ [] ∧ e.scope check_00e72ec6a4c3_7.context = .yes ∧
      e.sameSubject check_00e72ec6a4c3_7.subject = .yes ∧
      ∀ v ∈ check_00e72ec6a4c3_7.verbs, e.measure v check_00e72ec6a4c3_7.subject = .yes) ∧
    review check_00e72ec6a4c3_7 {e with outcome := f} = ((review check_00e72ec6a4c3_7 e).1, f check_00e72ec6a4c3_7.subject) :=
  ⟨recorded_iff check_00e72ec6a4c3_7 e, outcome_independent check_00e72ec6a4c3_7 e f⟩
example : tests check_00e72ec6a4c3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第三条（节选）　全民健身坚持以人民健康为中心，遵循依法合规、自愿平等、因地制宜、便民利民、科学文明、共建共享的原则，实行政府主导、社会协同、公众参与的机制。
制度和政策行动的记录与成效分核
-/
def check_5c63d7728e3c_3 : Rule :=
  ⟨"全民健身", ["坚持"], "以人民健康为中心，遵循依法合规、自愿平等、因地制宜、便民利民、科学文明、共建共享的原则，实行政府主导、社会协同、公众参与的机制"⟩
theorem rule_5c63d7728e3c_3 (e : Evidence) (f : String → Fact) :
    ((review check_5c63d7728e3c_3 e).1 = .recorded ↔
      check_5c63d7728e3c_3.verbs ≠ [] ∧ e.scope check_5c63d7728e3c_3.context = .yes ∧
      e.sameSubject check_5c63d7728e3c_3.subject = .yes ∧
      ∀ v ∈ check_5c63d7728e3c_3.verbs, e.measure v check_5c63d7728e3c_3.subject = .yes) ∧
    review check_5c63d7728e3c_3 {e with outcome := f} = ((review check_5c63d7728e3c_3 e).1, f check_5c63d7728e3c_3.subject) :=
  ⟨recorded_iff check_5c63d7728e3c_3 e, outcome_independent check_5c63d7728e3c_3 e f⟩
example : tests check_5c63d7728e3c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三条（节选）　农民专业合作社以农民为主体，遵循入社自愿、退社自由，成员地位平等、利益共享、风险共担的原则。
制度和政策行动的记录与成效分核
-/
def check_a8884e08eb54_3 : Rule :=
  ⟨"农民专业合作社以农民为主体，", ["遵循"], "入社自愿、退社自由，成员地位平等、利益共享、风险共担的原则"⟩
theorem rule_a8884e08eb54_3 (e : Evidence) (f : String → Fact) :
    ((review check_a8884e08eb54_3 e).1 = .recorded ↔
      check_a8884e08eb54_3.verbs ≠ [] ∧ e.scope check_a8884e08eb54_3.context = .yes ∧
      e.sameSubject check_a8884e08eb54_3.subject = .yes ∧
      ∀ v ∈ check_a8884e08eb54_3.verbs, e.measure v check_a8884e08eb54_3.subject = .yes) ∧
    review check_a8884e08eb54_3 {e with outcome := f} = ((review check_a8884e08eb54_3 e).1, f check_a8884e08eb54_3.subject) :=
  ⟨recorded_iff check_a8884e08eb54_3 e, outcome_independent check_a8884e08eb54_3 e f⟩
example : tests check_a8884e08eb54_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十八条（节选）　县级以上人民政府社会保险监督委员会以及财政、审计部门要依法加强监督、确保基本养老保险基金安全。
制度和政策行动的记录与成效分核
-/
def check_ba140424a521_38 : Rule :=
  ⟨"县级以上人民政府社会保险监督委员会以及财政、审计部门要依法", ["加强"], "监督、确保基本养老保险基金安全"⟩
theorem rule_ba140424a521_38 (e : Evidence) (f : String → Fact) :
    ((review check_ba140424a521_38 e).1 = .recorded ↔
      check_ba140424a521_38.verbs ≠ [] ∧ e.scope check_ba140424a521_38.context = .yes ∧
      e.sameSubject check_ba140424a521_38.subject = .yes ∧
      ∀ v ∈ check_ba140424a521_38.verbs, e.measure v check_ba140424a521_38.subject = .yes) ∧
    review check_ba140424a521_38 {e with outcome := f} = ((review check_ba140424a521_38 e).1, f check_ba140424a521_38.subject) :=
  ⟨recorded_iff check_ba140424a521_38 e, outcome_independent check_ba140424a521_38 e f⟩
example : tests check_ba140424a521_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十八条（节选）　厦门市实行省授权的地区统筹。
制度和政策行动的记录与成效分核
-/
def check_ba140424a521_48 : Rule :=
  ⟨"厦门市", ["实行"], "省授权的地区统筹"⟩
theorem rule_ba140424a521_48 (e : Evidence) (f : String → Fact) :
    ((review check_ba140424a521_48 e).1 = .recorded ↔
      check_ba140424a521_48.verbs ≠ [] ∧ e.scope check_ba140424a521_48.context = .yes ∧
      e.sameSubject check_ba140424a521_48.subject = .yes ∧
      ∀ v ∈ check_ba140424a521_48.verbs, e.measure v check_ba140424a521_48.subject = .yes) ∧
    review check_ba140424a521_48 {e with outcome := f} = ((review check_ba140424a521_48 e).1, f check_ba140424a521_48.subject) :=
  ⟨recorded_iff check_ba140424a521_48 e, outcome_independent check_ba140424a521_48 e f⟩
example : tests check_ba140424a521_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十一条（节选）　人民检察院依法履行法律监督职责，健全检调对接制度，完善参与化解纠纷工作机制，依法开展刑事和解工作，引导当事人选择适宜的途径解决纠纷。
制度和政策行动的记录与成效分核
-/
def check_9f21feb486e4_11 : Rule :=
  ⟨"人民检察院依法履行法律监督职责，", ["健全"], "检调对接制度，完善参与化解纠纷工作机制，依法开展刑事和解工作，引导当事人选择适宜的途径解决纠纷"⟩
theorem rule_9f21feb486e4_11 (e : Evidence) (f : String → Fact) :
    ((review check_9f21feb486e4_11 e).1 = .recorded ↔
      check_9f21feb486e4_11.verbs ≠ [] ∧ e.scope check_9f21feb486e4_11.context = .yes ∧
      e.sameSubject check_9f21feb486e4_11.subject = .yes ∧
      ∀ v ∈ check_9f21feb486e4_11.verbs, e.measure v check_9f21feb486e4_11.subject = .yes) ∧
    review check_9f21feb486e4_11 {e with outcome := f} = ((review check_9f21feb486e4_11 e).1, f check_9f21feb486e4_11.subject) :=
  ⟨recorded_iff check_9f21feb486e4_11 e, outcome_independent check_9f21feb486e4_11 e f⟩
example : tests check_9f21feb486e4_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十二条（节选）　县级人民政府在土地征迁、环境保护、道路交通、医疗纠纷、劳动争议、物业管理、消费者权益保护以及其他纠纷较为集中领域，整合行政、司法、调解、保险、鉴定、评估、公证等资源力量，建立一站式纠纷化解服务平台。
制度和政策行动的记录与成效分核
-/
def check_9f21feb486e4_52 : Rule :=
  ⟨"县级人民政府在土地征迁、环境保护、道路交通、医疗纠纷、劳动争议、物业管理、消费者权益保护以及其他纠纷较为集中领域，整合行政、司法、调解、保险、鉴定、评估、公证等资源力量，", ["建立"], "一站式纠纷化解服务平台"⟩
theorem rule_9f21feb486e4_52 (e : Evidence) (f : String → Fact) :
    ((review check_9f21feb486e4_52 e).1 = .recorded ↔
      check_9f21feb486e4_52.verbs ≠ [] ∧ e.scope check_9f21feb486e4_52.context = .yes ∧
      e.sameSubject check_9f21feb486e4_52.subject = .yes ∧
      ∀ v ∈ check_9f21feb486e4_52.verbs, e.measure v check_9f21feb486e4_52.subject = .yes) ∧
    review check_9f21feb486e4_52 {e with outcome := f} = ((review check_9f21feb486e4_52 e).1, f check_9f21feb486e4_52.subject) :=
  ⟨recorded_iff check_9f21feb486e4_52 e, outcome_independent check_9f21feb486e4_52 e f⟩
example : tests check_9f21feb486e4_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十四条（节选）　探索建立中立评估员队伍，在医疗纠纷、不动产纠纷、商事纠纷、侵权纠纷和知识产权纠纷等领域为纠纷当事人提供专业咨询或者辅导，引导当事人达成和解协议、调解协议。
制度和政策行动的记录与成效分核
-/
def check_9f21feb486e4_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立中立评估员队伍，在医疗纠纷、不动产纠纷、商事纠纷、侵权纠纷和知识产权纠纷等领域为纠纷当事人提供专业咨询或者辅导，引导当事人达成和解协议、调解协议"⟩
theorem rule_9f21feb486e4_54 (e : Evidence) (f : String → Fact) :
    ((review check_9f21feb486e4_54 e).1 = .recorded ↔
      check_9f21feb486e4_54.verbs ≠ [] ∧ e.scope check_9f21feb486e4_54.context = .yes ∧
      e.sameSubject check_9f21feb486e4_54.subject = .yes ∧
      ∀ v ∈ check_9f21feb486e4_54.verbs, e.measure v check_9f21feb486e4_54.subject = .yes) ∧
    review check_9f21feb486e4_54 {e with outcome := f} = ((review check_9f21feb486e4_54 e).1, f check_9f21feb486e4_54.subject) :=
  ⟨recorded_iff check_9f21feb486e4_54 e, outcome_independent check_9f21feb486e4_54 e f⟩
example : tests check_9f21feb486e4_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十九条（节选）　本省建立由生态环境主管部门检测、公安机关交通管理部门处罚、交通运输主管部门监督维修的在用车超标排放联合监管机制，加大对在用车超标排放的联合执法力度。
制度和政策行动的记录与成效分核
-/
def check_451fcd34a361_59 : Rule :=
  ⟨"本省", ["建立"], "由生态环境主管部门检测、公安机关交通管理部门处罚、交通运输主管部门监督维修的在用车超标排放联合监管机制，加大对在用车超标排放的联合执法力度"⟩
theorem rule_451fcd34a361_59 (e : Evidence) (f : String → Fact) :
    ((review check_451fcd34a361_59 e).1 = .recorded ↔
      check_451fcd34a361_59.verbs ≠ [] ∧ e.scope check_451fcd34a361_59.context = .yes ∧
      e.sameSubject check_451fcd34a361_59.subject = .yes ∧
      ∀ v ∈ check_451fcd34a361_59.verbs, e.measure v check_451fcd34a361_59.subject = .yes) ∧
    review check_451fcd34a361_59 {e with outcome := f} = ((review check_451fcd34a361_59 e).1, f check_451fcd34a361_59.subject) :=
  ⟨recorded_iff check_451fcd34a361_59 e, outcome_independent check_451fcd34a361_59 e f⟩
example : tests check_451fcd34a361_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四条（节选）　坚持中国共产党对妇女权益保障工作的全面领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制。
制度和政策行动的记录与成效分核
-/
def check_6b6067f62677_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对妇女权益保障工作的全面领导，建立政府主导、各方协同、社会参与的保障妇女权益工作机制"⟩
theorem rule_6b6067f62677_4 (e : Evidence) (f : String → Fact) :
    ((review check_6b6067f62677_4 e).1 = .recorded ↔
      check_6b6067f62677_4.verbs ≠ [] ∧ e.scope check_6b6067f62677_4.context = .yes ∧
      e.sameSubject check_6b6067f62677_4.subject = .yes ∧
      ∀ v ∈ check_6b6067f62677_4.verbs, e.measure v check_6b6067f62677_4.subject = .yes) ∧
    review check_6b6067f62677_4 {e with outcome := f} = ((review check_6b6067f62677_4 e).1, f check_6b6067f62677_4.subject) :=
  ⟨recorded_iff check_6b6067f62677_4 e, outcome_independent check_6b6067f62677_4 e f⟩
example : tests check_6b6067f62677_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第二条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_e013f4ca8f2e_2 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_e013f4ca8f2e_2 (e : Evidence) (f : String → Fact) :
    ((review check_e013f4ca8f2e_2 e).1 = .recorded ↔
      check_e013f4ca8f2e_2.verbs ≠ [] ∧ e.scope check_e013f4ca8f2e_2.context = .yes ∧
      e.sameSubject check_e013f4ca8f2e_2.subject = .yes ∧
      ∀ v ∈ check_e013f4ca8f2e_2.verbs, e.measure v check_e013f4ca8f2e_2.subject = .yes) ∧
    review check_e013f4ca8f2e_2 {e with outcome := f} = ((review check_e013f4ca8f2e_2 e).1, f check_e013f4ca8f2e_2.subject) :=
  ⟨recorded_iff check_e013f4ca8f2e_2 e, outcome_independent check_e013f4ca8f2e_2 e f⟩
example : tests check_e013f4ca8f2e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第四条（节选）　全社会都要重视母婴保健宣传教育工作，普及母婴保健科学知识。
制度和政策行动的记录与成效分核
-/
def check_66e0ce365311_4 : Rule :=
  ⟨"全社会都要重视母婴保健宣传教育工作，", ["普及"], "母婴保健科学知识"⟩
theorem rule_66e0ce365311_4 (e : Evidence) (f : String → Fact) :
    ((review check_66e0ce365311_4 e).1 = .recorded ↔
      check_66e0ce365311_4.verbs ≠ [] ∧ e.scope check_66e0ce365311_4.context = .yes ∧
      e.sameSubject check_66e0ce365311_4.subject = .yes ∧
      ∀ v ∈ check_66e0ce365311_4.verbs, e.measure v check_66e0ce365311_4.subject = .yes) ∧
    review check_66e0ce365311_4 {e with outcome := f} = ((review check_66e0ce365311_4 e).1, f check_66e0ce365311_4.subject) :=
  ⟨recorded_iff check_66e0ce365311_4 e, outcome_independent check_66e0ce365311_4 e f⟩
example : tests check_66e0ce365311_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第三条（节选）　平安建设坚持中国共产党的领导，坚持以人民为中心，坚持总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理与专项治理相结合。
制度和政策行动的记录与成效分核
-/
def check_55dd285e32aa_3 : Rule :=
  ⟨"平安建设", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持总体国家安全观，坚持统筹发展和安全，坚持系统治理、依法治理、综合治理、源头治理与专项治理相结合"⟩
theorem rule_55dd285e32aa_3 (e : Evidence) (f : String → Fact) :
    ((review check_55dd285e32aa_3 e).1 = .recorded ↔
      check_55dd285e32aa_3.verbs ≠ [] ∧ e.scope check_55dd285e32aa_3.context = .yes ∧
      e.sameSubject check_55dd285e32aa_3.subject = .yes ∧
      ∀ v ∈ check_55dd285e32aa_3.verbs, e.measure v check_55dd285e32aa_3.subject = .yes) ∧
    review check_55dd285e32aa_3 {e with outcome := f} = ((review check_55dd285e32aa_3 e).1, f check_55dd285e32aa_3.subject) :=
  ⟨recorded_iff check_55dd285e32aa_3 e, outcome_independent check_55dd285e32aa_3 e f⟩
example : tests check_55dd285e32aa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第一条（节选）　坚持以习近平新时代中国特色社会主义思想为指导，认真贯彻落实习近平总书记重要讲话重要指示批示精神和党中央、国务院决策部署，弘扬“马上就办、真抓实干”优良作风，深学争优、敢为争先、实干争效，加强机关效能建设，提高行政效能，保证政令畅通，促进依法行政，推进治理体系和治理能力现代化，根据国家有关法律、行政法规，结合本省实际，制定本条例。
制度和政策行动的记录与成效分核
-/
def check_711703063382_1 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，认真贯彻落实习近平总书记重要讲话重要指示批示精神和党中央、国务院决策部署，弘扬“马上就办、真抓实干”优良作风，深学争优、敢为争先、实干争效，加强机关效能建设，提高行政效能，保证政令畅通，促进依法行政，推进治理体系和治理能力现代化，根据国家有关法律、行政法规，结合本省实际，制定本条例"⟩
theorem rule_711703063382_1 (e : Evidence) (f : String → Fact) :
    ((review check_711703063382_1 e).1 = .recorded ↔
      check_711703063382_1.verbs ≠ [] ∧ e.scope check_711703063382_1.context = .yes ∧
      e.sameSubject check_711703063382_1.subject = .yes ∧
      ∀ v ∈ check_711703063382_1.verbs, e.measure v check_711703063382_1.subject = .yes) ∧
    review check_711703063382_1 {e with outcome := f} = ((review check_711703063382_1 e).1, f check_711703063382_1.subject) :=
  ⟨recorded_iff check_711703063382_1 e, outcome_independent check_711703063382_1 e f⟩
example : tests check_711703063382_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第五条（节选）　村镇建设应结合当地特点，提倡采用新技术、新工艺、新材料、新结构，提高建设水平。
制度和政策行动的记录与成效分核
-/
def check_75a7ddc08d4e_5 : Rule :=
  ⟨"村镇建设应结合当地特点，", ["提倡"], "采用新技术、新工艺、新材料、新结构，提高建设水平"⟩
theorem rule_75a7ddc08d4e_5 (e : Evidence) (f : String → Fact) :
    ((review check_75a7ddc08d4e_5 e).1 = .recorded ↔
      check_75a7ddc08d4e_5.verbs ≠ [] ∧ e.scope check_75a7ddc08d4e_5.context = .yes ∧
      e.sameSubject check_75a7ddc08d4e_5.subject = .yes ∧
      ∀ v ∈ check_75a7ddc08d4e_5.verbs, e.measure v check_75a7ddc08d4e_5.subject = .yes) ∧
    review check_75a7ddc08d4e_5 {e with outcome := f} = ((review check_75a7ddc08d4e_5 e).1, f check_75a7ddc08d4e_5.subject) :=
  ⟨recorded_iff check_75a7ddc08d4e_5 e, outcome_independent check_75a7ddc08d4e_5 e f⟩
example : tests check_75a7ddc08d4e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第三条（节选）　村集体依法履行财务管理职能，实行财务公开、民主理财制度。
制度和政策行动的记录与成效分核
-/
def check_a4e5b9f52cc8_3 : Rule :=
  ⟨"村集体依法履行财务管理职能，", ["实行"], "财务公开、民主理财制度"⟩
theorem rule_a4e5b9f52cc8_3 (e : Evidence) (f : String → Fact) :
    ((review check_a4e5b9f52cc8_3 e).1 = .recorded ↔
      check_a4e5b9f52cc8_3.verbs ≠ [] ∧ e.scope check_a4e5b9f52cc8_3.context = .yes ∧
      e.sameSubject check_a4e5b9f52cc8_3.subject = .yes ∧
      ∀ v ∈ check_a4e5b9f52cc8_3.verbs, e.measure v check_a4e5b9f52cc8_3.subject = .yes) ∧
    review check_a4e5b9f52cc8_3 {e with outcome := f} = ((review check_a4e5b9f52cc8_3 e).1, f check_a4e5b9f52cc8_3.subject) :=
  ⟨recorded_iff check_a4e5b9f52cc8_3 e, outcome_independent check_a4e5b9f52cc8_3 e f⟩
example : tests check_a4e5b9f52cc8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四十七条（节选）　发挥海峡论坛等交流平台作用，加强基层民间交流，扩大闽台海洋文化交流参与覆盖面和影响力。
制度和政策行动的记录与成效分核
-/
def check_94ce44fbded7_47 : Rule :=
  ⟨"发挥海峡论坛等交流平台作用，", ["加强"], "基层民间交流，扩大闽台海洋文化交流参与覆盖面和影响力"⟩
theorem rule_94ce44fbded7_47 (e : Evidence) (f : String → Fact) :
    ((review check_94ce44fbded7_47 e).1 = .recorded ↔
      check_94ce44fbded7_47.verbs ≠ [] ∧ e.scope check_94ce44fbded7_47.context = .yes ∧
      e.sameSubject check_94ce44fbded7_47.subject = .yes ∧
      ∀ v ∈ check_94ce44fbded7_47.verbs, e.measure v check_94ce44fbded7_47.subject = .yes) ∧
    review check_94ce44fbded7_47 {e with outcome := f} = ((review check_94ce44fbded7_47 e).1, f check_94ce44fbded7_47.subject) :=
  ⟨recorded_iff check_94ce44fbded7_47 e, outcome_independent check_94ce44fbded7_47 e f⟩
example : tests check_94ce44fbded7_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第四条（节选）　实行承包经营的企业，法定代表人和承包人为共同治安责任人。
制度和政策行动的记录与成效分核
-/
def check_c4cdc9040c4a_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "承包经营的企业，法定代表人和承包人为共同治安责任人"⟩
theorem rule_c4cdc9040c4a_4 (e : Evidence) (f : String → Fact) :
    ((review check_c4cdc9040c4a_4 e).1 = .recorded ↔
      check_c4cdc9040c4a_4.verbs ≠ [] ∧ e.scope check_c4cdc9040c4a_4.context = .yes ∧
      e.sameSubject check_c4cdc9040c4a_4.subject = .yes ∧
      ∀ v ∈ check_c4cdc9040c4a_4.verbs, e.measure v check_c4cdc9040c4a_4.subject = .yes) ∧
    review check_c4cdc9040c4a_4 {e with outcome := f} = ((review check_c4cdc9040c4a_4 e).1, f check_c4cdc9040c4a_4.subject) :=
  ⟨recorded_iff check_c4cdc9040c4a_4 e, outcome_independent check_c4cdc9040c4a_4 e f⟩
example : tests check_c4cdc9040c4a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第三条（节选）　坚持创新、协调、绿色、开放、共享的发展理念，坚持绿水青山就是金山银山，坚持生态惠民、生态利民、生态为民，坚持保护优先、节约优先、自然恢复为主，遵循依法促进、统筹规划、市场调节、城乡并重、全民参与的原则，正确处理保护与发展的关系，把生态文明建设融入本省经济建设、政治建设、文化建设、社会建设各方面与全过程。
制度和政策行动的记录与成效分核
-/
def check_a6d04900bfbf_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "创新、协调、绿色、开放、共享的发展理念，坚持绿水青山就是金山银山，坚持生态惠民、生态利民、生态为民，坚持保护优先、节约优先、自然恢复为主，遵循依法促进、统筹规划、市场调节、城乡并重、全民参与的原则，正确处理保护与发展的关系，把生态文明建设融入本省经济建设、政治建设、文化建设、社会建设各方面与全过程"⟩
theorem rule_a6d04900bfbf_3 (e : Evidence) (f : String → Fact) :
    ((review check_a6d04900bfbf_3 e).1 = .recorded ↔
      check_a6d04900bfbf_3.verbs ≠ [] ∧ e.scope check_a6d04900bfbf_3.context = .yes ∧
      e.sameSubject check_a6d04900bfbf_3.subject = .yes ∧
      ∀ v ∈ check_a6d04900bfbf_3.verbs, e.measure v check_a6d04900bfbf_3.subject = .yes) ∧
    review check_a6d04900bfbf_3 {e with outcome := f} = ((review check_a6d04900bfbf_3 e).1, f check_a6d04900bfbf_3.subject) :=
  ⟨recorded_iff check_a6d04900bfbf_3 e, outcome_independent check_a6d04900bfbf_3 e f⟩
example : tests check_a6d04900bfbf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第二十八条（节选）　发展生态经济，实现生产、消费、流通各环节绿色化、循环化、低碳化，加快绿色转型，推行生态产品市场化改革，运用经济手段进行环境治理和生态保护，建立体现生态产品价值的市场制度。
制度和政策行动的记录与成效分核
-/
def check_a6d04900bfbf_28 : Rule :=
  ⟨"发展生态经济，实现生产、消费、流通各环节绿色化、循环化、低碳化，", ["加快"], "绿色转型，推行生态产品市场化改革，运用经济手段进行环境治理和生态保护，建立体现生态产品价值的市场制度"⟩
theorem rule_a6d04900bfbf_28 (e : Evidence) (f : String → Fact) :
    ((review check_a6d04900bfbf_28 e).1 = .recorded ↔
      check_a6d04900bfbf_28.verbs ≠ [] ∧ e.scope check_a6d04900bfbf_28.context = .yes ∧
      e.sameSubject check_a6d04900bfbf_28.subject = .yes ∧
      ∀ v ∈ check_a6d04900bfbf_28.verbs, e.measure v check_a6d04900bfbf_28.subject = .yes) ∧
    review check_a6d04900bfbf_28 {e with outcome := f} = ((review check_a6d04900bfbf_28 e).1, f check_a6d04900bfbf_28.subject) :=
  ⟨recorded_iff check_a6d04900bfbf_28 e, outcome_independent check_a6d04900bfbf_28 e f⟩
example : tests check_a6d04900bfbf_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十五条（节选）　探索闽台知识产权融合发展新模式，鼓励和支持台湾同胞参加专利代理师资格考试和执业，以及申报担任知识产权技术调查官，发挥台胞科技特派员在农业科技创新中的作用，利用闽台知识产权联盟等合作平台，推动闽台知识产权产业项目对接、人才交流和保护协作。
制度和政策行动的记录与成效分核
-/
def check_1a181ee11d8c_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "闽台知识产权融合发展新模式，鼓励和支持台湾同胞参加专利代理师资格考试和执业，以及申报担任知识产权技术调查官，发挥台胞科技特派员在农业科技创新中的作用，利用闽台知识产权联盟等合作平台，推动闽台知识产权产业项目对接、人才交流和保护协作"⟩
theorem rule_1a181ee11d8c_45 (e : Evidence) (f : String → Fact) :
    ((review check_1a181ee11d8c_45 e).1 = .recorded ↔
      check_1a181ee11d8c_45.verbs ≠ [] ∧ e.scope check_1a181ee11d8c_45.context = .yes ∧
      e.sameSubject check_1a181ee11d8c_45.subject = .yes ∧
      ∀ v ∈ check_1a181ee11d8c_45.verbs, e.measure v check_1a181ee11d8c_45.subject = .yes) ∧
    review check_1a181ee11d8c_45 {e with outcome := f} = ((review check_1a181ee11d8c_45 e).1, f check_1a181ee11d8c_45.subject) :=
  ⟨recorded_iff check_1a181ee11d8c_45 e, outcome_independent check_1a181ee11d8c_45 e f⟩
example : tests check_1a181ee11d8c_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第四条（节选）　禁毒是全社会的共同责任，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_573f0acfc483_4 : Rule :=
  ⟨"禁毒是全社会的共同责任，", ["实行"], "政府统一领导，有关部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_573f0acfc483_4 (e : Evidence) (f : String → Fact) :
    ((review check_573f0acfc483_4 e).1 = .recorded ↔
      check_573f0acfc483_4.verbs ≠ [] ∧ e.scope check_573f0acfc483_4.context = .yes ∧
      e.sameSubject check_573f0acfc483_4.subject = .yes ∧
      ∀ v ∈ check_573f0acfc483_4.verbs, e.measure v check_573f0acfc483_4.subject = .yes) ∧
    review check_573f0acfc483_4 {e with outcome := f} = ((review check_573f0acfc483_4 e).1, f check_573f0acfc483_4.subject) :=
  ⟨recorded_iff check_573f0acfc483_4 e, outcome_independent check_573f0acfc483_4 e f⟩
example : tests check_573f0acfc483_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第九条（节选）　鼓励成立禁毒志愿者服务组织，支持禁毒志愿者、志愿者服务组织和其他社会组织参与禁毒宣传教育和戒毒社会服务。
制度和政策行动的记录与成效分核
-/
def check_573f0acfc483_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "成立禁毒志愿者服务组织，支持禁毒志愿者、志愿者服务组织和其他社会组织参与禁毒宣传教育和戒毒社会服务"⟩
theorem rule_573f0acfc483_9 (e : Evidence) (f : String → Fact) :
    ((review check_573f0acfc483_9 e).1 = .recorded ↔
      check_573f0acfc483_9.verbs ≠ [] ∧ e.scope check_573f0acfc483_9.context = .yes ∧
      e.sameSubject check_573f0acfc483_9.subject = .yes ∧
      ∀ v ∈ check_573f0acfc483_9.verbs, e.measure v check_573f0acfc483_9.subject = .yes) ∧
    review check_573f0acfc483_9 {e with outcome := f} = ((review check_573f0acfc483_9 e).1, f check_573f0acfc483_9.subject) :=
  ⟨recorded_iff check_573f0acfc483_9 e, outcome_independent check_573f0acfc483_9 e f⟩
example : tests check_573f0acfc483_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第九条（节选）　科学技术协会是科普工作的主要社会力量，组织开展群众性、社会性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动；
制度和政策行动的记录与成效分核
-/
def check_d253e906b541_9 : Rule :=
  ⟨"科学技术协会是科普工作的主要社会力量，", ["组织开展"], "群众性、社会性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动"⟩
theorem rule_d253e906b541_9 (e : Evidence) (f : String → Fact) :
    ((review check_d253e906b541_9 e).1 = .recorded ↔
      check_d253e906b541_9.verbs ≠ [] ∧ e.scope check_d253e906b541_9.context = .yes ∧
      e.sameSubject check_d253e906b541_9.subject = .yes ∧
      ∀ v ∈ check_d253e906b541_9.verbs, e.measure v check_d253e906b541_9.subject = .yes) ∧
    review check_d253e906b541_9 {e with outcome := f} = ((review check_d253e906b541_9 e).1, f check_d253e906b541_9.subject) :=
  ⟨recorded_iff check_d253e906b541_9 e, outcome_independent check_d253e906b541_9 e f⟩
example : tests check_d253e906b541_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三条（节选）　科学技术进步工作实行自主创新、重点跨越、支撑发展、引领未来的指导方针，实施科教兴省和可持续发展战略，构建区域创新体系。
制度和政策行动的记录与成效分核
-/
def check_4463078aba46_3 : Rule :=
  ⟨"科学技术进步工作", ["实行"], "自主创新、重点跨越、支撑发展、引领未来的指导方针，实施科教兴省和可持续发展战略，构建区域创新体系"⟩
theorem rule_4463078aba46_3 (e : Evidence) (f : String → Fact) :
    ((review check_4463078aba46_3 e).1 = .recorded ↔
      check_4463078aba46_3.verbs ≠ [] ∧ e.scope check_4463078aba46_3.context = .yes ∧
      e.sameSubject check_4463078aba46_3.subject = .yes ∧
      ∀ v ∈ check_4463078aba46_3.verbs, e.measure v check_4463078aba46_3.subject = .yes) ∧
    review check_4463078aba46_3 {e with outcome := f} = ((review check_4463078aba46_3 e).1, f check_4463078aba46_3.subject) :=
  ⟨recorded_iff check_4463078aba46_3 e, outcome_independent check_4463078aba46_3 e f⟩
example : tests check_4463078aba46_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
