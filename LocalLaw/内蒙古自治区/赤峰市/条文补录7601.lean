import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十一条（节选）　提出的地方性法规草案的规定与市人民代表大会及其常务委员会制定的其他地方性法规的相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_68191288a642_51 : Rule :=
  ⟨"提出的地方性法规草案的规定与市人民代表大会及其常务委员会制定的其他地方性法规的相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_68191288a642_51 (e : Evidence) :
    review check_68191288a642_51 e = .fulfilled ∨ review check_68191288a642_51 e = .exercised ∨
      review check_68191288a642_51 e = .prohibited ↔ occurred check_68191288a642_51 e :=
  event_iff check_68191288a642_51 e
example : tests check_68191288a642_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十二条（节选）　小米加工企业应当适应市场需求，
正向行为及其限定核对
-/
def check_d2e50ce4c58f_12 : Rule :=
  ⟨"小米加工企业", .duty, none, "适应", "市场需求"⟩
theorem rule_d2e50ce4c58f_12 (e : Evidence) :
    review check_d2e50ce4c58f_12 e = .fulfilled ∨ review check_d2e50ce4c58f_12 e = .exercised ∨
      review check_d2e50ce4c58f_12 e = .prohibited ↔ occurred check_d2e50ce4c58f_12 e :=
  event_iff check_d2e50ce4c58f_12 e
example : tests check_d2e50ce4c58f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十九条（节选）　市、旗县区人民政府有关部门应当设置废旧物资或者再生资源集中回收点，
正向行为及其限定核对
-/
def check_8447f03c27c9_19 : Rule :=
  ⟨"市、旗县区人民政府有关部门", .duty, none, "设置", "废旧物资或者再生资源集中回收点"⟩
theorem rule_8447f03c27c9_19 (e : Evidence) :
    review check_8447f03c27c9_19 e = .fulfilled ∨ review check_8447f03c27c9_19 e = .exercised ∨
      review check_8447f03c27c9_19 e = .prohibited ↔ occurred check_8447f03c27c9_19 e :=
  event_iff check_8447f03c27c9_19 e
example : tests check_8447f03c27c9_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十四条（节选）　农村牧区生活污水治理应当纳入水环境治理体系，
正向行为及其限定核对
-/
def check_8447f03c27c9_24 : Rule :=
  ⟨"农村牧区生活污水治理", .duty, none, "纳入", "水环境治理体系"⟩
theorem rule_8447f03c27c9_24 (e : Evidence) :
    review check_8447f03c27c9_24 e = .fulfilled ∨ review check_8447f03c27c9_24 e = .exercised ∨
      review check_8447f03c27c9_24 e = .prohibited ↔ occurred check_8447f03c27c9_24 e :=
  event_iff check_8447f03c27c9_24 e
example : tests check_8447f03c27c9_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第八条（节选）　新闻媒体应当宣传文明行为和文明行为促进工作，
正向行为及其限定核对
-/
def check_ca1911cce052_8 : Rule :=
  ⟨"新闻媒体", .duty, none, "宣传", "文明行为和文明行为促进工作"⟩
theorem rule_ca1911cce052_8 (e : Evidence) :
    review check_ca1911cce052_8 e = .fulfilled ∨ review check_ca1911cce052_8 e = .exercised ∨
      review check_ca1911cce052_8 e = .prohibited ↔ occurred check_ca1911cce052_8 e :=
  event_iff check_ca1911cce052_8 e
example : tests check_ca1911cce052_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十条（节选）　搭乘其他人员应当征得乘客同意；
正向行为及其限定核对
-/
def check_ca1911cce052_20 : Rule :=
  ⟨"搭乘其他人员", .duty, none, "征得", "乘客同意"⟩
theorem rule_ca1911cce052_20 (e : Evidence) :
    review check_ca1911cce052_20 e = .fulfilled ∨ review check_ca1911cce052_20 e = .exercised ∨
      review check_ca1911cce052_20 e = .prohibited ↔ occurred check_ca1911cce052_20 e :=
  event_iff check_ca1911cce052_20 e
example : tests check_ca1911cce052_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第二十条（节选）　市、旗县区人民政府及其有关部门应当适应电动车发展要求，
正向行为及其限定核对
-/
def check_0519e3739ad1_20 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, none, "适应", "电动车发展要求"⟩
theorem rule_0519e3739ad1_20 (e : Evidence) :
    review check_0519e3739ad1_20 e = .fulfilled ∨ review check_0519e3739ad1_20 e = .exercised ∨
      review check_0519e3739ad1_20 e = .prohibited ↔ occurred check_0519e3739ad1_20 e :=
  event_iff check_0519e3739ad1_20 e
example : tests check_0519e3739ad1_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第五条（节选）　红山文化遗址群的保护、管理和利用工作，应当纳入市、红山区人民政府的国民经济和社会发展规划、城乡规划，
正向行为及其限定核对
-/
def check_5bf3dd6a2f04_5 : Rule :=
  ⟨"红山文化遗址群的保护、管理和利用工作，", .duty, none, "纳入", "市、红山区人民政府的国民经济和社会发展规划、城乡规划"⟩
theorem rule_5bf3dd6a2f04_5 (e : Evidence) :
    review check_5bf3dd6a2f04_5 e = .fulfilled ∨ review check_5bf3dd6a2f04_5 e = .exercised ∨
      review check_5bf3dd6a2f04_5 e = .prohibited ↔ occurred check_5bf3dd6a2f04_5 e :=
  event_iff check_5bf3dd6a2f04_5 e
example : tests check_5bf3dd6a2f04_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十二条（节选）　对具有展示潜力的长城点段，可以结合展示服务需求按照规定适度进行局部修复展示。
可选行为及其限定核对
-/
def check_f87695877851_12 : Rule :=
  ⟨"对具有展示潜力的长城点段，", .option, none, "结合", "展示服务需求按照规定适度进行局部修复展示"⟩
theorem rule_f87695877851_12 (e : Evidence) :
    review check_f87695877851_12 e = .fulfilled ∨ review check_f87695877851_12 e = .exercised ∨
      review check_f87695877851_12 e = .prohibited ↔ occurred check_f87695877851_12 e :=
  event_iff check_f87695877851_12 e
example : tests check_f87695877851_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
