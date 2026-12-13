import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十六条（节选）　本市鼓励、扶持、促进会展业发展，支持企业、学校和其他组织创办或者争取国际性、全国性、区域性创新创业大赛、职业技能比赛等，有关部门应当做好服务保障工作。
正向行为及其限定核对
-/
def check_a219ed69cdee_16 : Rule :=
  ⟨"本市鼓励、扶持、促进会展业发展，支持企业、学校和其他组织创办或者争取国际性、全国性、区域性创新创业大赛、职业技能比赛等，有关部门", .duty, none, "做好", "服务保障工作"⟩
theorem rule_a219ed69cdee_16 (e : Evidence) :
    review check_a219ed69cdee_16 e = .fulfilled ∨ review check_a219ed69cdee_16 e = .exercised ∨
      review check_a219ed69cdee_16 e = .prohibited ↔ occurred check_a219ed69cdee_16 e :=
  event_iff check_a219ed69cdee_16 e
example : tests check_a219ed69cdee_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第七条（节选）　巡游车驾驶员在机场、车站、港口等客流集散地应当服从调度管理，
正向行为及其限定核对
-/
def check_c545c05869d9_7 : Rule :=
  ⟨"巡游车驾驶员在机场、车站、港口等客流集散地", .duty, none, "服从", "调度管理"⟩
theorem rule_c545c05869d9_7 (e : Evidence) :
    review check_c545c05869d9_7 e = .fulfilled ∨ review check_c545c05869d9_7 e = .exercised ∨
      review check_c545c05869d9_7 e = .prohibited ↔ occurred check_c545c05869d9_7 e :=
  event_iff check_c545c05869d9_7 e
example : tests check_c545c05869d9_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_644c50a64345_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_644c50a64345_5 (e : Evidence) :
    review check_644c50a64345_5 e = .fulfilled ∨ review check_644c50a64345_5 e = .exercised ∨
      review check_644c50a64345_5 e = .prohibited ↔ occurred check_644c50a64345_5 e :=
  event_iff check_644c50a64345_5 e
example : tests check_644c50a64345_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第六条（节选）　制定地方性法规应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_644c50a64345_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_644c50a64345_6 (e : Evidence) :
    review check_644c50a64345_6 e = .fulfilled ∨ review check_644c50a64345_6 e = .exercised ∨
      review check_644c50a64345_6 e = .prohibited ↔ occurred check_644c50a64345_6 e :=
  event_iff check_644c50a64345_6 e
example : tests check_644c50a64345_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十八条（节选）　市地方性法规案与市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_644c50a64345_58 : Rule :=
  ⟨"市地方性法规案与市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_644c50a64345_58 (e : Evidence) :
    review check_644c50a64345_58 e = .fulfilled ∨ review check_644c50a64345_58 e = .exercised ∨
      review check_644c50a64345_58 e = .prohibited ↔ occurred check_644c50a64345_58 e :=
  event_iff check_644c50a64345_58 e
example : tests check_644c50a64345_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第六十二条（节选）　地方立法活动所需经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_644c50a64345_62 : Rule :=
  ⟨"地方立法活动所需经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_644c50a64345_62 (e : Evidence) :
    review check_644c50a64345_62 e = .fulfilled ∨ review check_644c50a64345_62 e = .exercised ∨
      review check_644c50a64345_62 e = .prohibited ↔ occurred check_644c50a64345_62 e :=
  event_iff check_644c50a64345_62 e
example : tests check_644c50a64345_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市志愿服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6
原文节选
第九条（节选）　志愿服务资金、物资等的筹集、使用和管理应当依法接受有关部门的监管以及志愿者、捐赠者、资助者和社会的监督。
正向行为及其限定核对
-/
def check_b454a8964a22_9 : Rule :=
  ⟨"志愿服务资金、物资等的筹集、使用和管理", .duty, (some "依法"), "接受", "有关部门的监管以及志愿者、捐赠者、资助者和社会的监督"⟩
theorem rule_b454a8964a22_9 (e : Evidence) :
    review check_b454a8964a22_9 e = .fulfilled ∨ review check_b454a8964a22_9 e = .exercised ∨
      review check_b454a8964a22_9 e = .prohibited ↔ occurred check_b454a8964a22_9 e :=
  event_iff check_b454a8964a22_9 e
example : tests check_b454a8964a22_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十七条（节选）　在重要节日前后或者电商平台大型促销活动等快递业务高峰期，经营快递业务的企业应当做好业务量监测分析和信息沟通，
正向行为及其限定核对
-/
def check_3b5399f23622_17 : Rule :=
  ⟨"在重要节日前后或者电商平台大型促销活动等快递业务高峰期，经营快递业务的企业", .duty, none, "做好", "业务量监测分析和信息沟通"⟩
theorem rule_3b5399f23622_17 (e : Evidence) :
    review check_3b5399f23622_17 e = .fulfilled ∨ review check_3b5399f23622_17 e = .exercised ∨
      review check_3b5399f23622_17 e = .prohibited ↔ occurred check_3b5399f23622_17 e :=
  event_iff check_3b5399f23622_17 e
example : tests check_3b5399f23622_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十九条（节选）　编制海岸带保护专项规划，应当进行科学论证，
正向行为及其限定核对
-/
def check_52b38420a9d9_19 : Rule :=
  ⟨"编制海岸带保护专项规划，", .duty, none, "进行", "科学论证"⟩
theorem rule_52b38420a9d9_19 (e : Evidence) :
    review check_52b38420a9d9_19 e = .fulfilled ∨ review check_52b38420a9d9_19 e = .exercised ∨
      review check_52b38420a9d9_19 e = .prohibited ↔ occurred check_52b38420a9d9_19 e :=
  event_iff check_52b38420a9d9_19 e
example : tests check_52b38420a9d9_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十五条（节选）　限养区内不得进行高强度开发利用，
禁止行为与对象同案核对
-/
def check_52b38420a9d9_35 : Rule :=
  ⟨"限养区内", .ban, none, "进行", "高强度开发利用"⟩
theorem rule_52b38420a9d9_35 (e : Evidence) :
    review check_52b38420a9d9_35 e = .fulfilled ∨ review check_52b38420a9d9_35 e = .exercised ∨
      review check_52b38420a9d9_35 e = .prohibited ↔ occurred check_52b38420a9d9_35 e :=
  event_iff check_52b38420a9d9_35 e
example : tests check_52b38420a9d9_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十八条（节选）　占用业主共有的道路或者其他场地设置临时停车位的，不得影响道路通行，
禁止行为与对象同案核对
-/
def check_979647aa11db_18 : Rule :=
  ⟨"占用业主共有的道路或者其他场地设置临时停车位的，", .ban, none, "影响", "道路通行"⟩
theorem rule_979647aa11db_18 (e : Evidence) :
    review check_979647aa11db_18 e = .fulfilled ∨ review check_979647aa11db_18 e = .exercised ∨
      review check_979647aa11db_18 e = .prohibited ↔ occurred check_979647aa11db_18 e :=
  event_iff check_979647aa11db_18 e
example : tests check_979647aa11db_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十二条（节选）　电梯应当依法进行监督检验和定期检验，
正向行为及其限定核对
-/
def check_fc4a37c559f5_32 : Rule :=
  ⟨"电梯", .duty, (some "依法"), "进行", "监督检验和定期检验"⟩
theorem rule_fc4a37c559f5_32 (e : Evidence) :
    review check_fc4a37c559f5_32 e = .fulfilled ∨ review check_fc4a37c559f5_32 e = .exercised ∨
      review check_fc4a37c559f5_32 e = .prohibited ↔ occurred check_fc4a37c559f5_32 e :=
  event_iff check_fc4a37c559f5_32 e
example : tests check_fc4a37c559f5_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
