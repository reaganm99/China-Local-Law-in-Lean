import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十八条（节选）　自贸试验区实行国际货物贸易单一窗口服务模式，推动海关、边防、海事、税务、外汇管理等监管部门信息互换、监管互认、执法互助。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_18 : Rule :=
  ⟨"自贸试验区", ["实行"], "国际货物贸易单一窗口服务模式，推动海关、边防、海事、税务、外汇管理等监管部门信息互换、监管互认、执法互助"⟩
theorem rule_42a3bf1a96dd_18 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_18 e).1 = .recorded ↔
      check_42a3bf1a96dd_18.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_18.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_18.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_18.verbs, e.measure v check_42a3bf1a96dd_18.subject = .yes) ∧
    review check_42a3bf1a96dd_18 {e with outcome := f} = ((review check_42a3bf1a96dd_18 e).1, f check_42a3bf1a96dd_18.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_18 e, outcome_independent check_42a3bf1a96dd_18 e f⟩
example : tests check_42a3bf1a96dd_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十三条（节选）　自贸试验区实行内外贸一体化发展，鼓励自贸试验区内企业统筹开展国际和国内贸易，培育贸易新型业态和功能。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_23 : Rule :=
  ⟨"自贸试验区", ["实行"], "内外贸一体化发展，鼓励自贸试验区内企业统筹开展国际和国内贸易，培育贸易新型业态和功能"⟩
theorem rule_42a3bf1a96dd_23 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_23 e).1 = .recorded ↔
      check_42a3bf1a96dd_23.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_23.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_23.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_23.verbs, e.measure v check_42a3bf1a96dd_23.subject = .yes) ∧
    review check_42a3bf1a96dd_23 {e with outcome := f} = ((review check_42a3bf1a96dd_23 e).1, f check_42a3bf1a96dd_23.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_23 e, outcome_independent check_42a3bf1a96dd_23 e f⟩
example : tests check_42a3bf1a96dd_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十四条（节选）　支持开展跨境融资租赁服务，鼓励企业采用融资租赁方式开拓国际市场和引进国外先进设备，扩大高端设备进口。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_34 : Rule :=
  ⟨"", ["支持"], "开展跨境融资租赁服务，鼓励企业采用融资租赁方式开拓国际市场和引进国外先进设备，扩大高端设备进口"⟩
theorem rule_42a3bf1a96dd_34 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_34 e).1 = .recorded ↔
      check_42a3bf1a96dd_34.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_34.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_34.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_34.verbs, e.measure v check_42a3bf1a96dd_34.subject = .yes) ∧
    review check_42a3bf1a96dd_34 {e with outcome := f} = ((review check_42a3bf1a96dd_34 e).1, f check_42a3bf1a96dd_34.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_34 e, outcome_independent check_42a3bf1a96dd_34 e f⟩
example : tests check_42a3bf1a96dd_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十八条（节选）　自贸试验区全面推进产业技术创新、科技成果转移转化、国际创新合作等领域改革，完善以企业为主体的技术创新体系。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_38 : Rule :=
  ⟨"自贸试验区全面", ["推进"], "产业技术创新、科技成果转移转化、国际创新合作等领域改革，完善以企业为主体的技术创新体系"⟩
theorem rule_42a3bf1a96dd_38 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_38 e).1 = .recorded ↔
      check_42a3bf1a96dd_38.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_38.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_38.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_38.verbs, e.measure v check_42a3bf1a96dd_38.subject = .yes) ∧
    review check_42a3bf1a96dd_38 {e with outcome := f} = ((review check_42a3bf1a96dd_38 e).1, f check_42a3bf1a96dd_38.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_38 e, outcome_independent check_42a3bf1a96dd_38 e f⟩
example : tests check_42a3bf1a96dd_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十一条（节选）　自贸试验区推进跨国教育和人才培养合作，支持境外知名大学、科研教育机构与中方合作在自贸试验区内创办人才培养机构，鼓励中外教育机构共建学校和人才实习实训基地。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_41 : Rule :=
  ⟨"自贸试验区", ["推进"], "跨国教育和人才培养合作，支持境外知名大学、科研教育机构与中方合作在自贸试验区内创办人才培养机构，鼓励中外教育机构共建学校和人才实习实训基地"⟩
theorem rule_42a3bf1a96dd_41 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_41 e).1 = .recorded ↔
      check_42a3bf1a96dd_41.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_41.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_41.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_41.verbs, e.measure v check_42a3bf1a96dd_41.subject = .yes) ∧
    review check_42a3bf1a96dd_41 {e with outcome := f} = ((review check_42a3bf1a96dd_41 e).1, f check_42a3bf1a96dd_41.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_41 e, outcome_independent check_42a3bf1a96dd_41 e f⟩
example : tests check_42a3bf1a96dd_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十九条（节选）　支持自贸试验区与中部、长江经济带其他地区建立协同发展机制，推进传统产业的跨区域整合、技术改造和转型升级，支持承接符合环保等要求的先进产业、国内外知名企业生产基地等向自贸试验区内转移，推动中部地区和长江经济带产业合理布局。
工作措施与目标分列核对
-/
def check_42a3bf1a96dd_49 : Rule :=
  ⟨"", ["支持"], "自贸试验区与中部、长江经济带其他地区建立协同发展机制，推进传统产业的跨区域整合、技术改造和转型升级，支持承接符合环保等要求的先进产业、国内外知名企业生产基地等向自贸试验区内转移，推动中部地区和长江经济带产业合理布局"⟩
theorem rule_42a3bf1a96dd_49 (e : Evidence) (f : String → Fact) :
    ((review check_42a3bf1a96dd_49 e).1 = .recorded ↔
      check_42a3bf1a96dd_49.verbs ≠ [] ∧ e.scope check_42a3bf1a96dd_49.context = .yes ∧
      e.sameSubject check_42a3bf1a96dd_49.subject = .yes ∧
      ∀ v ∈ check_42a3bf1a96dd_49.verbs, e.measure v check_42a3bf1a96dd_49.subject = .yes) ∧
    review check_42a3bf1a96dd_49 {e with outcome := f} = ((review check_42a3bf1a96dd_49 e).1, f check_42a3bf1a96dd_49.subject) :=
  ⟨recorded_iff check_42a3bf1a96dd_49 e, outcome_independent check_42a3bf1a96dd_49 e f⟩
example : tests check_42a3bf1a96dd_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第四十一条（节选）　鼓励专利服务机构开展国际专利中介服务，支持单位和个人申请国外专利，支持企业通过专利转让、专利许可或者企业并购等方式引进国外先进专利技术。
工作措施与目标分列核对
-/
def check_5516b293877e_41 : Rule :=
  ⟨"", ["鼓励"], "专利服务机构开展国际专利中介服务，支持单位和个人申请国外专利，支持企业通过专利转让、专利许可或者企业并购等方式引进国外先进专利技术"⟩
theorem rule_5516b293877e_41 (e : Evidence) (f : String → Fact) :
    ((review check_5516b293877e_41 e).1 = .recorded ↔
      check_5516b293877e_41.verbs ≠ [] ∧ e.scope check_5516b293877e_41.context = .yes ∧
      e.sameSubject check_5516b293877e_41.subject = .yes ∧
      ∀ v ∈ check_5516b293877e_41.verbs, e.measure v check_5516b293877e_41.subject = .yes) ∧
    review check_5516b293877e_41 {e with outcome := f} = ((review check_5516b293877e_41 e).1, f check_5516b293877e_41.subject) :=
  ⟨recorded_iff check_5516b293877e_41 e, outcome_independent check_5516b293877e_41 e f⟩
example : tests check_5516b293877e_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十六条（节选）　县级以上人民政府建立健全义务教育经费的审计监督和统计公告制度，加强对实施义务教育经费拨付、使用、效益等的监督、检查。
工作措施与目标分列核对
-/
def check_ff0a24b463c4_56 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "健全义务教育经费的审计监督和统计公告制度，加强对实施义务教育经费拨付、使用、效益等的监督、检查"⟩
theorem rule_ff0a24b463c4_56 (e : Evidence) (f : String → Fact) :
    ((review check_ff0a24b463c4_56 e).1 = .recorded ↔
      check_ff0a24b463c4_56.verbs ≠ [] ∧ e.scope check_ff0a24b463c4_56.context = .yes ∧
      e.sameSubject check_ff0a24b463c4_56.subject = .yes ∧
      ∀ v ∈ check_ff0a24b463c4_56.verbs, e.measure v check_ff0a24b463c4_56.subject = .yes) ∧
    review check_ff0a24b463c4_56 {e with outcome := f} = ((review check_ff0a24b463c4_56 e).1, f check_ff0a24b463c4_56.subject) :=
  ⟨recorded_iff check_ff0a24b463c4_56 e, outcome_independent check_ff0a24b463c4_56 e f⟩
example : tests check_ff0a24b463c4_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十八条（节选）　县级以上人民政府实行义务教育督导制度。
工作措施与目标分列核对
-/
def check_ff0a24b463c4_58 : Rule :=
  ⟨"县级以上人民政府", ["实行"], "义务教育督导制度"⟩
theorem rule_ff0a24b463c4_58 (e : Evidence) (f : String → Fact) :
    ((review check_ff0a24b463c4_58 e).1 = .recorded ↔
      check_ff0a24b463c4_58.verbs ≠ [] ∧ e.scope check_ff0a24b463c4_58.context = .yes ∧
      e.sameSubject check_ff0a24b463c4_58.subject = .yes ∧
      ∀ v ∈ check_ff0a24b463c4_58.verbs, e.measure v check_ff0a24b463c4_58.subject = .yes) ∧
    review check_ff0a24b463c4_58 {e with outcome := f} = ((review check_ff0a24b463c4_58 e).1, f check_ff0a24b463c4_58.subject) :=
  ⟨recorded_iff check_ff0a24b463c4_58 e, outcome_independent check_ff0a24b463c4_58 e f⟩
example : tests check_ff0a24b463c4_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第二条（节选）　乡镇人民代表大会实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_520d7301fdcd_2 : Rule :=
  ⟨"乡镇人民代表大会", ["实行"], "民主集中制的原则"⟩
theorem rule_520d7301fdcd_2 (e : Evidence) (f : String → Fact) :
    ((review check_520d7301fdcd_2 e).1 = .recorded ↔
      check_520d7301fdcd_2.verbs ≠ [] ∧ e.scope check_520d7301fdcd_2.context = .yes ∧
      e.sameSubject check_520d7301fdcd_2.subject = .yes ∧
      ∀ v ∈ check_520d7301fdcd_2.verbs, e.measure v check_520d7301fdcd_2.subject = .yes) ∧
    review check_520d7301fdcd_2 {e with outcome := f} = ((review check_520d7301fdcd_2 e).1, f check_520d7301fdcd_2.subject) :=
  ⟨recorded_iff check_520d7301fdcd_2 e, outcome_independent check_520d7301fdcd_2 e f⟩
example : tests check_520d7301fdcd_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第二十三条（节选）　县级以上人民代表大会及其常务委员会依法加强对乡镇人民代表大会工作的联系、指导和监督。
工作措施与目标分列核对
-/
def check_520d7301fdcd_23 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会依法", ["加强"], "对乡镇人民代表大会工作的联系、指导和监督"⟩
theorem rule_520d7301fdcd_23 (e : Evidence) (f : String → Fact) :
    ((review check_520d7301fdcd_23 e).1 = .recorded ↔
      check_520d7301fdcd_23.verbs ≠ [] ∧ e.scope check_520d7301fdcd_23.context = .yes ∧
      e.sameSubject check_520d7301fdcd_23.subject = .yes ∧
      ∀ v ∈ check_520d7301fdcd_23.verbs, e.measure v check_520d7301fdcd_23.subject = .yes) ∧
    review check_520d7301fdcd_23 {e with outcome := f} = ((review check_520d7301fdcd_23 e).1, f check_520d7301fdcd_23.subject) :=
  ⟨recorded_iff check_520d7301fdcd_23 e, outcome_independent check_520d7301fdcd_23 e f⟩
example : tests check_520d7301fdcd_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十三条（节选）　县级以上地方总工会建立法律顾问组织和工资集体协商指导组织，为企业、企业工会和职工开展平等协商、签订集体合同、协调解决劳动争议等提供法律、政策、信息咨询服务和帮助。
工作措施与目标分列核对
-/
def check_a5e0560f81e7_33 : Rule :=
  ⟨"县级以上地方总工会", ["建立"], "法律顾问组织和工资集体协商指导组织，为企业、企业工会和职工开展平等协商、签订集体合同、协调解决劳动争议等提供法律、政策、信息咨询服务和帮助"⟩
theorem rule_a5e0560f81e7_33 (e : Evidence) (f : String → Fact) :
    ((review check_a5e0560f81e7_33 e).1 = .recorded ↔
      check_a5e0560f81e7_33.verbs ≠ [] ∧ e.scope check_a5e0560f81e7_33.context = .yes ∧
      e.sameSubject check_a5e0560f81e7_33.subject = .yes ∧
      ∀ v ∈ check_a5e0560f81e7_33.verbs, e.measure v check_a5e0560f81e7_33.subject = .yes) ∧
    review check_a5e0560f81e7_33 {e with outcome := f} = ((review check_a5e0560f81e7_33 e).1, f check_a5e0560f81e7_33.subject) :=
  ⟨recorded_iff check_a5e0560f81e7_33 e, outcome_independent check_a5e0560f81e7_33 e f⟩
example : tests check_a5e0560f81e7_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第七条（节选）　支持中国（湖北）自由贸易试验区、开发区、高新区等积极运用改革创新办法，实施先行先试各项政策，发挥引领示范作用。
工作措施与目标分列核对
-/
def check_fccf89162cd6_7 : Rule :=
  ⟨"", ["支持"], "中国（湖北）自由贸易试验区、开发区、高新区等积极运用改革创新办法，实施先行先试各项政策，发挥引领示范作用"⟩
theorem rule_fccf89162cd6_7 (e : Evidence) (f : String → Fact) :
    ((review check_fccf89162cd6_7 e).1 = .recorded ↔
      check_fccf89162cd6_7.verbs ≠ [] ∧ e.scope check_fccf89162cd6_7.context = .yes ∧
      e.sameSubject check_fccf89162cd6_7.subject = .yes ∧
      ∀ v ∈ check_fccf89162cd6_7.verbs, e.measure v check_fccf89162cd6_7.subject = .yes) ∧
    review check_fccf89162cd6_7 {e with outcome := f} = ((review check_fccf89162cd6_7 e).1, f check_fccf89162cd6_7.subject) :=
  ⟨recorded_iff check_fccf89162cd6_7 e, outcome_independent check_fccf89162cd6_7 e f⟩
example : tests check_fccf89162cd6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十五条（节选）　县级以上人民政府及有关部门全面推行行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，完善行政执法程序，严格规范公正文明执法。
工作措施与目标分列核对
-/
def check_fccf89162cd6_45 : Rule :=
  ⟨"县级以上人民政府及有关部门全面", ["推行"], "行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，完善行政执法程序，严格规范公正文明执法"⟩
theorem rule_fccf89162cd6_45 (e : Evidence) (f : String → Fact) :
    ((review check_fccf89162cd6_45 e).1 = .recorded ↔
      check_fccf89162cd6_45.verbs ≠ [] ∧ e.scope check_fccf89162cd6_45.context = .yes ∧
      e.sameSubject check_fccf89162cd6_45.subject = .yes ∧
      ∀ v ∈ check_fccf89162cd6_45.verbs, e.measure v check_fccf89162cd6_45.subject = .yes) ∧
    review check_fccf89162cd6_45 {e with outcome := f} = ((review check_fccf89162cd6_45 e).1, f check_fccf89162cd6_45.subject) :=
  ⟨recorded_iff check_fccf89162cd6_45 e, outcome_independent check_fccf89162cd6_45 e f⟩
example : tests check_fccf89162cd6_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十三条（节选）　支持开展农村土地综合整治工作，因地制宜开展低丘缓坡、荒滩等未利用地开发利用和工矿废弃地复耕利用，加大对废弃矿山植被恢复和生态建设工程的资金支持。
工作措施与目标分列核对
-/
def check_c07c8100ec8d_23 : Rule :=
  ⟨"", ["支持"], "开展农村土地综合整治工作，因地制宜开展低丘缓坡、荒滩等未利用地开发利用和工矿废弃地复耕利用，加大对废弃矿山植被恢复和生态建设工程的资金支持"⟩
theorem rule_c07c8100ec8d_23 (e : Evidence) (f : String → Fact) :
    ((review check_c07c8100ec8d_23 e).1 = .recorded ↔
      check_c07c8100ec8d_23.verbs ≠ [] ∧ e.scope check_c07c8100ec8d_23.context = .yes ∧
      e.sameSubject check_c07c8100ec8d_23.subject = .yes ∧
      ∀ v ∈ check_c07c8100ec8d_23.verbs, e.measure v check_c07c8100ec8d_23.subject = .yes) ∧
    review check_c07c8100ec8d_23 {e with outcome := f} = ((review check_c07c8100ec8d_23 e).1, f check_c07c8100ec8d_23.subject) :=
  ⟨recorded_iff check_c07c8100ec8d_23 e, outcome_independent check_c07c8100ec8d_23 e f⟩
example : tests check_c07c8100ec8d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第十五条（节选）　鼓励和引导各类金融机构创新金融产品和服务方式，加大对扶贫开发的金融支持。
两项措施逐项核对
-/
def check_26c40f5c1c83_15 : Rule :=
  ⟨"", ["鼓励", "引导"], "各类金融机构创新金融产品和服务方式，加大对扶贫开发的金融支持"⟩
theorem rule_26c40f5c1c83_15 (e : Evidence) (f : String → Fact) :
    ((review check_26c40f5c1c83_15 e).1 = .recorded ↔
      check_26c40f5c1c83_15.verbs ≠ [] ∧ e.scope check_26c40f5c1c83_15.context = .yes ∧
      e.sameSubject check_26c40f5c1c83_15.subject = .yes ∧
      ∀ v ∈ check_26c40f5c1c83_15.verbs, e.measure v check_26c40f5c1c83_15.subject = .yes) ∧
    review check_26c40f5c1c83_15 {e with outcome := f} = ((review check_26c40f5c1c83_15 e).1, f check_26c40f5c1c83_15.subject) :=
  ⟨recorded_iff check_26c40f5c1c83_15 e, outcome_independent check_26c40f5c1c83_15 e f⟩
example : tests check_26c40f5c1c83_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十五条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_8ce4bcdbcd26_25 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_8ce4bcdbcd26_25 (e : Evidence) (f : String → Fact) :
    ((review check_8ce4bcdbcd26_25 e).1 = .recorded ↔
      check_8ce4bcdbcd26_25.verbs ≠ [] ∧ e.scope check_8ce4bcdbcd26_25.context = .yes ∧
      e.sameSubject check_8ce4bcdbcd26_25.subject = .yes ∧
      ∀ v ∈ check_8ce4bcdbcd26_25.verbs, e.measure v check_8ce4bcdbcd26_25.subject = .yes) ∧
    review check_8ce4bcdbcd26_25 {e with outcome := f} = ((review check_8ce4bcdbcd26_25 e).1, f check_8ce4bcdbcd26_25.subject) :=
  ⟨recorded_iff check_8ce4bcdbcd26_25 e, outcome_independent check_8ce4bcdbcd26_25 e f⟩
example : tests check_8ce4bcdbcd26_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第九条（节选）　鼓励社会力量依法开展困难救助、捐资助学、教育培训、就业创业支持、法律服务等保障妇女权益的社会公益活动。
工作措施与目标分列核对
-/
def check_404c86af48be_9 : Rule :=
  ⟨"", ["鼓励"], "社会力量依法开展困难救助、捐资助学、教育培训、就业创业支持、法律服务等保障妇女权益的社会公益活动"⟩
theorem rule_404c86af48be_9 (e : Evidence) (f : String → Fact) :
    ((review check_404c86af48be_9 e).1 = .recorded ↔
      check_404c86af48be_9.verbs ≠ [] ∧ e.scope check_404c86af48be_9.context = .yes ∧
      e.sameSubject check_404c86af48be_9.subject = .yes ∧
      ∀ v ∈ check_404c86af48be_9.verbs, e.measure v check_404c86af48be_9.subject = .yes) ∧
    review check_404c86af48be_9 {e with outcome := f} = ((review check_404c86af48be_9 e).1, f check_404c86af48be_9.subject) :=
  ⟨recorded_iff check_404c86af48be_9 e, outcome_independent check_404c86af48be_9 e f⟩
example : tests check_404c86af48be_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十三条（节选）　工会建立劳动法律监督组织或者设立劳动法律监督员，依法对企业、事业单位、社会组织遵守劳动法律法规的情况进行监督。
工作措施与目标分列核对
-/
def check_6d2ca807370c_23 : Rule :=
  ⟨"工会", ["建立"], "劳动法律监督组织或者设立劳动法律监督员，依法对企业、事业单位、社会组织遵守劳动法律法规的情况进行监督"⟩
theorem rule_6d2ca807370c_23 (e : Evidence) (f : String → Fact) :
    ((review check_6d2ca807370c_23 e).1 = .recorded ↔
      check_6d2ca807370c_23.verbs ≠ [] ∧ e.scope check_6d2ca807370c_23.context = .yes ∧
      e.sameSubject check_6d2ca807370c_23.subject = .yes ∧
      ∀ v ∈ check_6d2ca807370c_23.verbs, e.measure v check_6d2ca807370c_23.subject = .yes) ∧
    review check_6d2ca807370c_23 {e with outcome := f} = ((review check_6d2ca807370c_23 e).1, f check_6d2ca807370c_23.subject) :=
  ⟨recorded_iff check_6d2ca807370c_23 e, outcome_independent check_6d2ca807370c_23 e f⟩
example : tests check_6d2ca807370c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第三十二条（节选）　各级人民政府鼓励和扶持兴办盲人按摩机构、工（农）疗机构、辅助性工场和其他福利性单位，集中安排残疾人就业。
两项措施逐项核对
-/
def check_b335d74bc9ca_32 : Rule :=
  ⟨"各级人民政府", ["鼓励", "扶持"], "兴办盲人按摩机构、工（农）疗机构、辅助性工场和其他福利性单位，集中安排残疾人就业"⟩
theorem rule_b335d74bc9ca_32 (e : Evidence) (f : String → Fact) :
    ((review check_b335d74bc9ca_32 e).1 = .recorded ↔
      check_b335d74bc9ca_32.verbs ≠ [] ∧ e.scope check_b335d74bc9ca_32.context = .yes ∧
      e.sameSubject check_b335d74bc9ca_32.subject = .yes ∧
      ∀ v ∈ check_b335d74bc9ca_32.verbs, e.measure v check_b335d74bc9ca_32.subject = .yes) ∧
    review check_b335d74bc9ca_32 {e with outcome := f} = ((review check_b335d74bc9ca_32 e).1, f check_b335d74bc9ca_32.subject) :=
  ⟨recorded_iff check_b335d74bc9ca_32 e, outcome_independent check_b335d74bc9ca_32 e f⟩
example : tests check_b335d74bc9ca_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十八条（节选）　上级国家机关扶持民族自治地方建设物资集散中心和农副产品、矿产品、民族工业用品贸易中心，促进民族贸易的发展。
工作措施与目标分列核对
-/
def check_b8a9cbb76102_18 : Rule :=
  ⟨"上级国家机关", ["扶持"], "民族自治地方建设物资集散中心和农副产品、矿产品、民族工业用品贸易中心，促进民族贸易的发展"⟩
theorem rule_b8a9cbb76102_18 (e : Evidence) (f : String → Fact) :
    ((review check_b8a9cbb76102_18 e).1 = .recorded ↔
      check_b8a9cbb76102_18.verbs ≠ [] ∧ e.scope check_b8a9cbb76102_18.context = .yes ∧
      e.sameSubject check_b8a9cbb76102_18.subject = .yes ∧
      ∀ v ∈ check_b8a9cbb76102_18.verbs, e.measure v check_b8a9cbb76102_18.subject = .yes) ∧
    review check_b8a9cbb76102_18 {e with outcome := f} = ((review check_b8a9cbb76102_18 e).1, f check_b8a9cbb76102_18.subject) :=
  ⟨recorded_iff check_b8a9cbb76102_18 e, outcome_independent check_b8a9cbb76102_18 e f⟩
example : tests check_b8a9cbb76102_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第十二条（节选）　鼓励企业增加就业岗位，扶持失业人员和残疾人就业。
工作措施与目标分列核对
-/
def check_436973e351c5_12 : Rule :=
  ⟨"", ["鼓励"], "企业增加就业岗位，扶持失业人员和残疾人就业"⟩
theorem rule_436973e351c5_12 (e : Evidence) (f : String → Fact) :
    ((review check_436973e351c5_12 e).1 = .recorded ↔
      check_436973e351c5_12.verbs ≠ [] ∧ e.scope check_436973e351c5_12.context = .yes ∧
      e.sameSubject check_436973e351c5_12.subject = .yes ∧
      ∀ v ∈ check_436973e351c5_12.verbs, e.measure v check_436973e351c5_12.subject = .yes) ∧
    review check_436973e351c5_12 {e with outcome := f} = ((review check_436973e351c5_12 e).1, f check_436973e351c5_12.subject) :=
  ⟨recorded_iff check_436973e351c5_12 e, outcome_independent check_436973e351c5_12 e f⟩
example : tests check_436973e351c5_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第二十八条（节选）　县级以上地方总工会统筹使用同级人民政府给予的经费补助，支持基层工会开展劳动法律监督工作。
工作措施与目标分列核对
-/
def check_72726385ed4a_28 : Rule :=
  ⟨"县级以上地方总工会", ["统筹"], "使用同级人民政府给予的经费补助，支持基层工会开展劳动法律监督工作"⟩
theorem rule_72726385ed4a_28 (e : Evidence) (f : String → Fact) :
    ((review check_72726385ed4a_28 e).1 = .recorded ↔
      check_72726385ed4a_28.verbs ≠ [] ∧ e.scope check_72726385ed4a_28.context = .yes ∧
      e.sameSubject check_72726385ed4a_28.subject = .yes ∧
      ∀ v ∈ check_72726385ed4a_28.verbs, e.measure v check_72726385ed4a_28.subject = .yes) ∧
    review check_72726385ed4a_28 {e with outcome := f} = ((review check_72726385ed4a_28 e).1, f check_72726385ed4a_28.subject) :=
  ⟨recorded_iff check_72726385ed4a_28 e, outcome_independent check_72726385ed4a_28 e f⟩
example : tests check_72726385ed4a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十七条（节选）　鼓励开发区创建各类国家级、省级示范基地或者示范园区，支持企业建设新兴产业发展联盟和产业技术创新战略联盟。
工作措施与目标分列核对
-/
def check_6bc1d3a5fdd7_27 : Rule :=
  ⟨"", ["鼓励"], "开发区创建各类国家级、省级示范基地或者示范园区，支持企业建设新兴产业发展联盟和产业技术创新战略联盟"⟩
theorem rule_6bc1d3a5fdd7_27 (e : Evidence) (f : String → Fact) :
    ((review check_6bc1d3a5fdd7_27 e).1 = .recorded ↔
      check_6bc1d3a5fdd7_27.verbs ≠ [] ∧ e.scope check_6bc1d3a5fdd7_27.context = .yes ∧
      e.sameSubject check_6bc1d3a5fdd7_27.subject = .yes ∧
      ∀ v ∈ check_6bc1d3a5fdd7_27.verbs, e.measure v check_6bc1d3a5fdd7_27.subject = .yes) ∧
    review check_6bc1d3a5fdd7_27 {e with outcome := f} = ((review check_6bc1d3a5fdd7_27 e).1, f check_6bc1d3a5fdd7_27.subject) :=
  ⟨recorded_iff check_6bc1d3a5fdd7_27 e, outcome_independent check_6bc1d3a5fdd7_27 e f⟩
example : tests check_6bc1d3a5fdd7_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三十七条（节选）　支持在开发区组建行业商（协）会等社会组织，支持其依法开展工作。
工作措施与目标分列核对
-/
def check_6bc1d3a5fdd7_37 : Rule :=
  ⟨"", ["支持"], "在开发区组建行业商（协）会等社会组织，支持其依法开展工作"⟩
theorem rule_6bc1d3a5fdd7_37 (e : Evidence) (f : String → Fact) :
    ((review check_6bc1d3a5fdd7_37 e).1 = .recorded ↔
      check_6bc1d3a5fdd7_37.verbs ≠ [] ∧ e.scope check_6bc1d3a5fdd7_37.context = .yes ∧
      e.sameSubject check_6bc1d3a5fdd7_37.subject = .yes ∧
      ∀ v ∈ check_6bc1d3a5fdd7_37.verbs, e.measure v check_6bc1d3a5fdd7_37.subject = .yes) ∧
    review check_6bc1d3a5fdd7_37 {e with outcome := f} = ((review check_6bc1d3a5fdd7_37 e).1, f check_6bc1d3a5fdd7_37.subject) :=
  ⟨recorded_iff check_6bc1d3a5fdd7_37 e, outcome_independent check_6bc1d3a5fdd7_37 e f⟩
example : tests check_6bc1d3a5fdd7_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第三十九条（节选）　开发区培育和发展专业化、国际化的律师事务所以及仲裁、调解、公证、鉴定等法律服务机构，鼓励境内外法律服务机构在开发区依法开展法律专业服务。
工作措施与目标分列核对
-/
def check_6bc1d3a5fdd7_39 : Rule :=
  ⟨"开发区培育和发展专业化、国际化的律师事务所以及仲裁、调解、公证、鉴定等法律服务机构，", ["鼓励"], "境内外法律服务机构在开发区依法开展法律专业服务"⟩
theorem rule_6bc1d3a5fdd7_39 (e : Evidence) (f : String → Fact) :
    ((review check_6bc1d3a5fdd7_39 e).1 = .recorded ↔
      check_6bc1d3a5fdd7_39.verbs ≠ [] ∧ e.scope check_6bc1d3a5fdd7_39.context = .yes ∧
      e.sameSubject check_6bc1d3a5fdd7_39.subject = .yes ∧
      ∀ v ∈ check_6bc1d3a5fdd7_39.verbs, e.measure v check_6bc1d3a5fdd7_39.subject = .yes) ∧
    review check_6bc1d3a5fdd7_39 {e with outcome := f} = ((review check_6bc1d3a5fdd7_39 e).1, f check_6bc1d3a5fdd7_39.subject) :=
  ⟨recorded_iff check_6bc1d3a5fdd7_39 e, outcome_independent check_6bc1d3a5fdd7_39 e f⟩
example : tests check_6bc1d3a5fdd7_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十四条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等为志愿者提供志愿服务专业知识和技能培训，并对本单位的志愿者参加志愿服务活动给予支持。
两项措施逐项核对
-/
def check_2ea001829bc1_34 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、人民团体、社会组织等为志愿者提供志愿服务专业知识和技能培训，并对本单位的志愿者参加志愿服务活动给予支持"⟩
theorem rule_2ea001829bc1_34 (e : Evidence) (f : String → Fact) :
    ((review check_2ea001829bc1_34 e).1 = .recorded ↔
      check_2ea001829bc1_34.verbs ≠ [] ∧ e.scope check_2ea001829bc1_34.context = .yes ∧
      e.sameSubject check_2ea001829bc1_34.subject = .yes ∧
      ∀ v ∈ check_2ea001829bc1_34.verbs, e.measure v check_2ea001829bc1_34.subject = .yes) ∧
    review check_2ea001829bc1_34 {e with outcome := f} = ((review check_2ea001829bc1_34 e).1, f check_2ea001829bc1_34.subject) :=
  ⟨recorded_iff check_2ea001829bc1_34 e, outcome_independent check_2ea001829bc1_34 e f⟩
example : tests check_2ea001829bc1_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十五条（节选）　鼓励慈善组织加强专业化建设，支持慈善组织、专业服务机构、志愿服务组织以及社会工作者、志愿者加强协作，推动慈善与社会工作融合发展，提高慈善服务水平。
工作措施与目标分列核对
-/
def check_43035e93b678_25 : Rule :=
  ⟨"", ["鼓励"], "慈善组织加强专业化建设，支持慈善组织、专业服务机构、志愿服务组织以及社会工作者、志愿者加强协作，推动慈善与社会工作融合发展，提高慈善服务水平"⟩
theorem rule_43035e93b678_25 (e : Evidence) (f : String → Fact) :
    ((review check_43035e93b678_25 e).1 = .recorded ↔
      check_43035e93b678_25.verbs ≠ [] ∧ e.scope check_43035e93b678_25.context = .yes ∧
      e.sameSubject check_43035e93b678_25.subject = .yes ∧
      ∀ v ∈ check_43035e93b678_25.verbs, e.measure v check_43035e93b678_25.subject = .yes) ∧
    review check_43035e93b678_25 {e with outcome := f} = ((review check_43035e93b678_25 e).1, f check_43035e93b678_25.subject) :=
  ⟨recorded_iff check_43035e93b678_25 e, outcome_independent check_43035e93b678_25 e f⟩
example : tests check_43035e93b678_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十五条（节选）　鼓励利用废弃荒地复垦造林。
工作措施与目标分列核对
-/
def check_c5379a1fe1a7_15 : Rule :=
  ⟨"", ["鼓励"], "利用废弃荒地复垦造林"⟩
theorem rule_c5379a1fe1a7_15 (e : Evidence) (f : String → Fact) :
    ((review check_c5379a1fe1a7_15 e).1 = .recorded ↔
      check_c5379a1fe1a7_15.verbs ≠ [] ∧ e.scope check_c5379a1fe1a7_15.context = .yes ∧
      e.sameSubject check_c5379a1fe1a7_15.subject = .yes ∧
      ∀ v ∈ check_c5379a1fe1a7_15.verbs, e.measure v check_c5379a1fe1a7_15.subject = .yes) ∧
    review check_c5379a1fe1a7_15 {e with outcome := f} = ((review check_c5379a1fe1a7_15 e).1, f check_c5379a1fe1a7_15.subject) :=
  ⟨recorded_iff check_c5379a1fe1a7_15 e, outcome_independent check_c5379a1fe1a7_15 e f⟩
example : tests check_c5379a1fe1a7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第五条（节选）　省人民政府加强对石家河遗址保护工作的领导，协调解决石家河遗址保护工作中的重大问题。
工作措施与目标分列核对
-/
def check_a11a0060db5d_5 : Rule :=
  ⟨"省人民政府", ["加强"], "对石家河遗址保护工作的领导，协调解决石家河遗址保护工作中的重大问题"⟩
theorem rule_a11a0060db5d_5 (e : Evidence) (f : String → Fact) :
    ((review check_a11a0060db5d_5 e).1 = .recorded ↔
      check_a11a0060db5d_5.verbs ≠ [] ∧ e.scope check_a11a0060db5d_5.context = .yes ∧
      e.sameSubject check_a11a0060db5d_5.subject = .yes ∧
      ∀ v ∈ check_a11a0060db5d_5.verbs, e.measure v check_a11a0060db5d_5.subject = .yes) ∧
    review check_a11a0060db5d_5 {e with outcome := f} = ((review check_a11a0060db5d_5 e).1, f check_a11a0060db5d_5.subject) :=
  ⟨recorded_iff check_a11a0060db5d_5 e, outcome_independent check_a11a0060db5d_5 e f⟩
example : tests check_a11a0060db5d_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十六条（节选）　科协配合教育、科技等有关部门采取多种措施，在中小学及青少年中广泛开展科普活动，培养青少年对科学技术的兴趣和爱好，掌握基本的科学知识和技能，提高科技素养和实践能力。
工作措施与目标分列核对
-/
def check_bdaaecb9f166_16 : Rule :=
  ⟨"科协配合教育、科技等有关部门", ["采取"], "多种措施，在中小学及青少年中广泛开展科普活动，培养青少年对科学技术的兴趣和爱好，掌握基本的科学知识和技能，提高科技素养和实践能力"⟩
theorem rule_bdaaecb9f166_16 (e : Evidence) (f : String → Fact) :
    ((review check_bdaaecb9f166_16 e).1 = .recorded ↔
      check_bdaaecb9f166_16.verbs ≠ [] ∧ e.scope check_bdaaecb9f166_16.context = .yes ∧
      e.sameSubject check_bdaaecb9f166_16.subject = .yes ∧
      ∀ v ∈ check_bdaaecb9f166_16.verbs, e.measure v check_bdaaecb9f166_16.subject = .yes) ∧
    review check_bdaaecb9f166_16 {e with outcome := f} = ((review check_bdaaecb9f166_16 e).1, f check_bdaaecb9f166_16.subject) :=
  ⟨recorded_iff check_bdaaecb9f166_16 e, outcome_independent check_bdaaecb9f166_16 e f⟩
example : tests check_bdaaecb9f166_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第四十六条（节选）　鼓励有条件的县级以上人民政府根据科学技术发展规划和需要设立有关基金，支持社会力量依法设立科学技术基金，资助科学技术人员开展基础研究和应用研究、中小企业开展技术创新，推动科技成果转化与应用。
工作措施与目标分列核对
-/
def check_b5e8166d7f08_46 : Rule :=
  ⟨"", ["鼓励"], "有条件的县级以上人民政府根据科学技术发展规划和需要设立有关基金，支持社会力量依法设立科学技术基金，资助科学技术人员开展基础研究和应用研究、中小企业开展技术创新，推动科技成果转化与应用"⟩
theorem rule_b5e8166d7f08_46 (e : Evidence) (f : String → Fact) :
    ((review check_b5e8166d7f08_46 e).1 = .recorded ↔
      check_b5e8166d7f08_46.verbs ≠ [] ∧ e.scope check_b5e8166d7f08_46.context = .yes ∧
      e.sameSubject check_b5e8166d7f08_46.subject = .yes ∧
      ∀ v ∈ check_b5e8166d7f08_46.verbs, e.measure v check_b5e8166d7f08_46.subject = .yes) ∧
    review check_b5e8166d7f08_46 {e with outcome := f} = ((review check_b5e8166d7f08_46 e).1, f check_b5e8166d7f08_46.subject) :=
  ⟨recorded_iff check_b5e8166d7f08_46 e, outcome_independent check_b5e8166d7f08_46 e f⟩
example : tests check_b5e8166d7f08_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
