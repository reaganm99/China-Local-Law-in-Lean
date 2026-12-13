import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十一条（节选）　供水、供电、供气、供热、通信等公用企事业单位应当优化业务办理模式、强化业务协同，
正向行为及其限定核对
-/
def check_5ba6611f49a4_21 : Rule :=
  ⟨"供水、供电、供气、供热、通信等公用企事业单位", .duty, none, "优化", "业务办理模式、强化业务协同"⟩
theorem rule_5ba6611f49a4_21 (e : Evidence) :
    review check_5ba6611f49a4_21 e = .fulfilled ∨ review check_5ba6611f49a4_21 e = .exercised ∨
      review check_5ba6611f49a4_21 e = .prohibited ↔ occurred check_5ba6611f49a4_21 e :=
  event_iff check_5ba6611f49a4_21 e
example : tests check_5ba6611f49a4_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_6cb0dcf265d9_60 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_6cb0dcf265d9_60 (e : Evidence) :
    review check_6cb0dcf265d9_60 e = .fulfilled ∨ review check_6cb0dcf265d9_60 e = .exercised ∨
      review check_6cb0dcf265d9_60 e = .prohibited ↔ occurred check_6cb0dcf265d9_60 e :=
  event_iff check_6cb0dcf265d9_60 e
example : tests check_6cb0dcf265d9_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第三条（节选）　大佛寺石窟保护工作应当贯彻文物保护工作方针，
正向行为及其限定核对
-/
def check_09534db470f8_3 : Rule :=
  ⟨"大佛寺石窟保护工作", .duty, none, "贯彻", "文物保护工作方针"⟩
theorem rule_09534db470f8_3 (e : Evidence) :
    review check_09534db470f8_3 e = .fulfilled ∨ review check_09534db470f8_3 e = .exercised ∨
      review check_09534db470f8_3 e = .prohibited ↔ occurred check_09534db470f8_3 e :=
  event_iff check_09534db470f8_3 e
example : tests check_09534db470f8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第十五条（节选）　在大佛寺石窟保护范围和建设控制地带内，不得建设污染大佛寺石窟及其环境的设施，
禁止行为与对象同案核对
-/
def check_09534db470f8_15 : Rule :=
  ⟨"在大佛寺石窟保护范围和建设控制地带内，", .ban, none, "建设", "污染大佛寺石窟及其环境的设施"⟩
theorem rule_09534db470f8_15 (e : Evidence) :
    review check_09534db470f8_15 e = .fulfilled ∨ review check_09534db470f8_15 e = .exercised ∨
      review check_09534db470f8_15 e = .prohibited ↔ occurred check_09534db470f8_15 e :=
  event_iff check_09534db470f8_15 e
example : tests check_09534db470f8_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十一条（节选）　生活垃圾处理设施的建设应当符合国家、省和本市有关标准、技术规范，
正向行为及其限定核对
-/
def check_ae5fe15a34b6_21 : Rule :=
  ⟨"生活垃圾处理设施的建设", .duty, none, "符合", "国家、省和本市有关标准、技术规范"⟩
theorem rule_ae5fe15a34b6_21 (e : Evidence) :
    review check_ae5fe15a34b6_21 e = .fulfilled ∨ review check_ae5fe15a34b6_21 e = .exercised ∨
      review check_ae5fe15a34b6_21 e = .prohibited ↔ occurred check_ae5fe15a34b6_21 e :=
  event_iff check_ae5fe15a34b6_21 e
example : tests check_ae5fe15a34b6_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第三十一条（节选）　餐饮、住宿、娱乐等服务性经营者可以采取环保提示、价格优惠等方式引导消费者减少垃圾的产生，
可选行为及其限定核对
-/
def check_ae5fe15a34b6_31 : Rule :=
  ⟨"餐饮、住宿、娱乐等服务性经营者", .option, none, "采取", "环保提示、价格优惠等方式引导消费者减少垃圾的产生"⟩
theorem rule_ae5fe15a34b6_31 (e : Evidence) :
    review check_ae5fe15a34b6_31 e = .fulfilled ∨ review check_ae5fe15a34b6_31 e = .exercised ∨
      review check_ae5fe15a34b6_31 e = .prohibited ↔ occurred check_ae5fe15a34b6_31 e :=
  event_iff check_ae5fe15a34b6_31 e
example : tests check_ae5fe15a34b6_31 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第九条（节选）　从事农业生产经营的组织和个人应当自觉履行生态环境保护义务，
正向行为及其限定核对
-/
def check_c3614a2155ae_9 : Rule :=
  ⟨"从事农业生产经营的组织和个人", .duty, (some "自觉"), "履行", "生态环境保护义务"⟩
theorem rule_c3614a2155ae_9 (e : Evidence) :
    review check_c3614a2155ae_9 e = .fulfilled ∨ review check_c3614a2155ae_9 e = .exercised ∨
      review check_c3614a2155ae_9 e = .prohibited ↔ occurred check_c3614a2155ae_9 e :=
  event_iff check_c3614a2155ae_9 e
example : tests check_c3614a2155ae_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
