import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十二条（节选）　大会秘书处应当召开有各专门委员会负责人参加的代表议案处理协调工作会议，
同一记录办理事项核对
-/
def check_6c0ccca11d67_12 : Rule :=
  ⟨"大会秘书处应当", false, .actConvene, "有各专门委员会负责人参加的代表议案处理协调工作会议"⟩
theorem rule_6c0ccca11d67_12 (e : Evidence) :
    review check_6c0ccca11d67_12 e = .matched ↔ backed check_6c0ccca11d67_12 e :=
  matched_iff check_6c0ccca11d67_12 e
example : tests check_6c0ccca11d67_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第六条（节选）　单位、个人和其他组织都应当遵守城乡文明工作和公共文明行为的各项规定，
同一记录办理事项核对
-/
def check_e38a1a1b5c30_6 : Rule :=
  ⟨"单位、个人和其他组织都应当", false, .actObserve, "城乡文明工作和公共文明行为的各项规定"⟩
theorem rule_e38a1a1b5c30_6 (e : Evidence) :
    review check_e38a1a1b5c30_6 e = .matched ↔ backed check_e38a1a1b5c30_6 e :=
  matched_iff check_e38a1a1b5c30_6 e
example : tests check_e38a1a1b5c30_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第三条（节选）　城市绿化应当遵循以人为本、全民参与、共建共享的理念，
同一记录办理事项核对
-/
def check_ac4ce39fa7fc_3 : Rule :=
  ⟨"城市绿化应当", false, .actFollow, "以人为本、全民参与、共建共享的理念"⟩
theorem rule_ac4ce39fa7fc_3 (e : Evidence) :
    review check_ac4ce39fa7fc_3 e = .matched ↔ backed check_ac4ce39fa7fc_3 e :=
  matched_iff check_ac4ce39fa7fc_3 e
example : tests check_ac4ce39fa7fc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十一条（节选）　老年人的子女及其他依法负有赡养、扶养或扶助义务的人，应当履行对老年人经济供养、生活照料、健康关心和精神慰藉等义务，
同一记录办理事项核对
-/
def check_8bd8b17d80c3_11 : Rule :=
  ⟨"老年人的子女及其他依法负有赡养、扶养或扶助义务的人，应当", false, .actFulfill, "对老年人经济供养、生活照料、健康关心和精神慰藉等义务"⟩
theorem rule_8bd8b17d80c3_11 (e : Evidence) :
    review check_8bd8b17d80c3_11 e = .matched ↔ backed check_8bd8b17d80c3_11 e :=
  matched_iff check_8bd8b17d80c3_11 e
example : tests check_8bd8b17d80c3_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第十五条（节选）　从事城市客运、物流、环卫、邮政、金融押运、配送快递等相关单位，应当配备符合机动车排放标准的车辆，
同一记录办理事项核对
-/
def check_bb0aee8de5a2_15 : Rule :=
  ⟨"从事城市客运、物流、环卫、邮政、金融押运、配送快递等相关单位，应当", false, .actEquip, "符合机动车排放标准的车辆"⟩
theorem rule_bb0aee8de5a2_15 (e : Evidence) :
    review check_bb0aee8de5a2_15 e = .matched ↔ backed check_bb0aee8de5a2_15 e :=
  matched_iff check_bb0aee8de5a2_15 e
example : tests check_bb0aee8de5a2_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十一条（节选）　邮政企业按照有关规定设置邮筒（箱）、邮政报刊亭等服务设施，有关部门应当提供便利条件。
同一记录办理事项核对
-/
def check_eb4dafc7cff9_11 : Rule :=
  ⟨"邮政企业按照有关规定设置邮筒（箱）、邮政报刊亭等服务设施，有关部门应当", false, .actSupply, "便利条件"⟩
theorem rule_eb4dafc7cff9_11 (e : Evidence) :
    review check_eb4dafc7cff9_11 e = .matched ↔ backed check_eb4dafc7cff9_11 e :=
  matched_iff check_eb4dafc7cff9_11 e
example : tests check_eb4dafc7cff9_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第九条（节选）　工业、仓储物流、科研用地可以采取长期租赁、先租后让、租让结合、弹性年期方式供应。
同一记录可选事项核对
-/
def check_b3838dfe8653_9 : Rule :=
  ⟨"工业、仓储物流、科研用地可以", true, .actTake, "长期租赁、先租后让、租让结合、弹性年期方式供应"⟩
theorem rule_b3838dfe8653_9 (e : Evidence) :
    review check_b3838dfe8653_9 e = .matched ↔ backed check_b3838dfe8653_9 e :=
  matched_iff check_b3838dfe8653_9 e
example : tests check_b3838dfe8653_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
