import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十九条（节选）　有关专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_68191288a642_29 : Rule :=
  ⟨"有关专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_68191288a642_29 (e : Evidence) :
    review check_68191288a642_29 e = .matched ↔ backed check_68191288a642_29 e :=
  matched_iff check_68191288a642_29 e
example : tests check_68191288a642_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十四条（节选）　从事小米及其产品销售的单位和个人应当遵守市场秩序，
同一记录办理事项核对
-/
def check_d2e50ce4c58f_14 : Rule :=
  ⟨"从事小米及其产品销售的单位和个人应当", false, .actObserve, "市场秩序"⟩
theorem rule_d2e50ce4c58f_14 (e : Evidence) :
    review check_d2e50ce4c58f_14 e = .matched ↔ backed check_d2e50ce4c58f_14 e :=
  matched_iff check_d2e50ce4c58f_14 e
example : tests check_d2e50ce4c58f_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十五条（节选）　集市、农贸市场应当完善环境卫生配套设施，
同一记录办理事项核对
-/
def check_8447f03c27c9_35 : Rule :=
  ⟨"集市、农贸市场应当", false, .actImprove, "环境卫生配套设施"⟩
theorem rule_8447f03c27c9_35 (e : Evidence) :
    review check_8447f03c27c9_35 e = .matched ↔ backed check_8447f03c27c9_35 e :=
  matched_iff check_8447f03c27c9_35 e
example : tests check_8447f03c27c9_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第四条（节选）　供热应当遵循统一规划、配套建设，
同一记录办理事项核对
-/
def check_8cfeb20a30c7_4 : Rule :=
  ⟨"供热应当", false, .actFollow, "统一规划、配套建设"⟩
theorem rule_8cfeb20a30c7_4 (e : Evidence) :
    review check_8cfeb20a30c7_4 e = .matched ↔ backed check_8cfeb20a30c7_4 e :=
  matched_iff check_8cfeb20a30c7_4 e
example : tests check_8cfeb20a30c7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十三条（节选）　水利工程施工应当采取本条例第十一条规定的扬尘污染防治措施，
同一记录办理事项核对
-/
def check_ae57c8ed8677_13 : Rule :=
  ⟨"水利工程施工应当", false, .actTake, "本条例第十一条规定的扬尘污染防治措施"⟩
theorem rule_ae57c8ed8677_13 (e : Evidence) :
    review check_ae57c8ed8677_13 e = .matched ↔ backed check_ae57c8ed8677_13 e :=
  matched_iff check_ae57c8ed8677_13 e
example : tests check_ae57c8ed8677_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第十条（节选）　电动车及其蓄电池生产者、销售者、维修者应当提供废旧蓄电池更换、回收服务，
同一记录办理事项核对
-/
def check_0519e3739ad1_10 : Rule :=
  ⟨"电动车及其蓄电池生产者、销售者、维修者应当", false, .actSupply, "废旧蓄电池更换、回收服务"⟩
theorem rule_0519e3739ad1_10 (e : Evidence) :
    review check_0519e3739ad1_10 e = .matched ↔ backed check_0519e3739ad1_10 e :=
  matched_iff check_0519e3739ad1_10 e
example : tests check_0519e3739ad1_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第四条（节选）　市、旗县区人民政府应当落实草原确权工作，
同一记录办理事项核对
-/
def check_eb9d6bd10dd5_4 : Rule :=
  ⟨"市、旗县区人民政府应当", false, .actImplement, "草原确权工作"⟩
theorem rule_eb9d6bd10dd5_4 (e : Evidence) :
    review check_eb9d6bd10dd5_4 e = .matched ↔ backed check_eb9d6bd10dd5_4 e :=
  matched_iff check_eb9d6bd10dd5_4 e
example : tests check_eb9d6bd10dd5_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
