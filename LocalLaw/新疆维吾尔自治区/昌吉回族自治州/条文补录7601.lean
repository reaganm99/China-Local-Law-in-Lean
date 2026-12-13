import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六条（节选）　自治州立法应当适应改革需要，
正向行为及其限定核对
-/
def check_5618bb46c001_6 : Rule :=
  ⟨"自治州立法", .duty, none, "适应", "改革需要"⟩
theorem rule_5618bb46c001_6 (e : Evidence) :
    review check_5618bb46c001_6 e = .fulfilled ∨ review check_5618bb46c001_6 e = .exercised ∨
      review check_5618bb46c001_6 e = .prohibited ↔ occurred check_5618bb46c001_6 e :=
  event_iff check_5618bb46c001_6 e
example : tests check_5618bb46c001_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十八条（节选）　法规草案有关内容与其他地方性法规、自治条例和单行条例规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_5618bb46c001_58 : Rule :=
  ⟨"法规草案有关内容与其他地方性法规、自治条例和单行条例规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_5618bb46c001_58 (e : Evidence) :
    review check_5618bb46c001_58 e = .fulfilled ∨ review check_5618bb46c001_58 e = .exercised ∨
      review check_5618bb46c001_58 e = .prohibited ↔ occurred check_5618bb46c001_58 e :=
  event_iff check_5618bb46c001_58 e
example : tests check_5618bb46c001_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第七条（节选）　全社会应当尊重公益活动参与者，
正向行为及其限定核对
-/
def check_503b1aa3c4d5_7 : Rule :=
  ⟨"全社会", .duty, none, "尊重", "公益活动参与者"⟩
theorem rule_503b1aa3c4d5_7 (e : Evidence) :
    review check_503b1aa3c4d5_7 e = .fulfilled ∨ review check_503b1aa3c4d5_7 e = .exercised ∨
      review check_503b1aa3c4d5_7 e = .prohibited ↔ occurred check_503b1aa3c4d5_7 e :=
  event_iff check_503b1aa3c4d5_7 e
example : tests check_503b1aa3c4d5_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十七条（节选）　开展公益活动，不得危害国家安全、损害社会公共利益和他人合法权益，
禁止行为与对象同案核对
-/
def check_503b1aa3c4d5_17 : Rule :=
  ⟨"开展公益活动，", .ban, none, "危害", "国家安全、损害社会公共利益和他人合法权益"⟩
theorem rule_503b1aa3c4d5_17 (e : Evidence) :
    review check_503b1aa3c4d5_17 e = .fulfilled ∨ review check_503b1aa3c4d5_17 e = .exercised ∨
      review check_503b1aa3c4d5_17 e = .prohibited ↔ occurred check_503b1aa3c4d5_17 e :=
  event_iff check_503b1aa3c4d5_17 e
example : tests check_503b1aa3c4d5_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第八条（节选）　北庭故城遗址建设控制地带的建筑应当保持传统格局、历史风貌和空间尺度，
正向行为及其限定核对
-/
def check_557ac8777303_8 : Rule :=
  ⟨"北庭故城遗址建设控制地带的建筑", .duty, none, "保持", "传统格局、历史风貌和空间尺度"⟩
theorem rule_557ac8777303_8 (e : Evidence) :
    review check_557ac8777303_8 e = .fulfilled ∨ review check_557ac8777303_8 e = .exercised ∨
      review check_557ac8777303_8 e = .prohibited ↔ occurred check_557ac8777303_8 e :=
  event_iff check_557ac8777303_8 e
example : tests check_557ac8777303_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十条（节选）　城乡规划审批机关可以委托本级城乡规划委员会组织技术审查机构以及相关部门或者专家，
可选行为及其限定核对
-/
def check_da8b8b846083_20 : Rule :=
  ⟨"城乡规划审批机关", .option, none, "委托", "本级城乡规划委员会组织技术审查机构以及相关部门或者专家"⟩
theorem rule_da8b8b846083_20 (e : Evidence) :
    review check_da8b8b846083_20 e = .fulfilled ∨ review check_da8b8b846083_20 e = .exercised ∨
      review check_da8b8b846083_20 e = .prohibited ↔ occurred check_da8b8b846083_20 e :=
  event_iff check_da8b8b846083_20 e
example : tests check_da8b8b846083_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十五条（节选）　城乡规划确定的市政基础设施和公共服务设施用地以及其他需要依法保护的用地，未经法定程序，不得改变用途。
禁止行为与对象同案核对
-/
def check_da8b8b846083_25 : Rule :=
  ⟨"城乡规划确定的市政基础设施和公共服务设施用地以及其他需要依法保护的用地，未经法定程序，", .ban, none, "改变", "用途"⟩
theorem rule_da8b8b846083_25 (e : Evidence) :
    review check_da8b8b846083_25 e = .fulfilled ∨ review check_da8b8b846083_25 e = .exercised ∨
      review check_da8b8b846083_25 e = .prohibited ↔ occurred check_da8b8b846083_25 e :=
  event_iff check_da8b8b846083_25 e
example : tests check_da8b8b846083_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
