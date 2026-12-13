import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二条（节选）　本条例所称企业技术进步，是指企业以高端化、智能化、绿色化为方向，采用新技术、新工艺、新设备、新材料、新模式而进行的技术创新、技术改造、技术推广、质量管理等活动。
本法规术语与完整定义的双向比对
-/
def check_0a7fa5f7b162_2 : Rule :=
  ⟨"企业技术进步", "企业以高端化、智能化、绿色化为方向，采用新技术、新工艺、新设备、新材料、新模式而进行的技术创新、技术改造、技术推广、质量管理等活动"⟩
theorem rule_0a7fa5f7b162_2 (e : Review) :
    assess check_0a7fa5f7b162_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a7fa5f7b162_2.term = .yes ∧
      ((e.description check_0a7fa5f7b162_2.meaning = .yes ∧ e.usage check_0a7fa5f7b162_2.term = .no) ∨
       (e.description check_0a7fa5f7b162_2.meaning = .no ∧ e.usage check_0a7fa5f7b162_2.term = .yes)) :=
  conflict_iff check_0a7fa5f7b162_2 e
example : tests check_0a7fa5f7b162_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十六条（节选）　本规定所称市政设施管理部门是指市市政公用事业管理部门和区市政设施管理部门。
本法规术语与完整定义的双向比对
-/
def check_50cc0b53432a_16 : Rule :=
  ⟨"市政设施管理部门", "市市政公用事业管理部门和区市政设施管理部门"⟩
theorem rule_50cc0b53432a_16 (e : Review) :
    assess check_50cc0b53432a_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_50cc0b53432a_16.term = .yes ∧
      ((e.description check_50cc0b53432a_16.meaning = .yes ∧ e.usage check_50cc0b53432a_16.term = .no) ∨
       (e.description check_50cc0b53432a_16.meaning = .no ∧ e.usage check_50cc0b53432a_16.term = .yes)) :=
  conflict_iff check_50cc0b53432a_16 e
example : tests check_50cc0b53432a_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第三条（节选）　本条例所称户外广告，是指在城市建（构）筑物、城市轨道交通设施地面部分和城市公共交通工具等载体的外部公共空间，城市道路以及各类户外公共场地发布的各种形式的商业广告、公益广告。
本法规术语与完整定义的双向比对
-/
def check_3dd15d4afca7_3 : Rule :=
  ⟨"户外广告", "在城市建（构）筑物、城市轨道交通设施地面部分和城市公共交通工具等载体的外部公共空间，城市道路以及各类户外公共场地发布的各种形式的商业广告、公益广告"⟩
theorem rule_3dd15d4afca7_3 (e : Review) :
    assess check_3dd15d4afca7_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3dd15d4afca7_3.term = .yes ∧
      ((e.description check_3dd15d4afca7_3.meaning = .yes ∧ e.usage check_3dd15d4afca7_3.term = .no) ∨
       (e.description check_3dd15d4afca7_3.meaning = .no ∧ e.usage check_3dd15d4afca7_3.term = .yes)) :=
  conflict_iff check_3dd15d4afca7_3 e
example : tests check_3dd15d4afca7_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第二条（节选）　本条例所称教育督导，是指市、县（市、区）人民政府对教育工作进行的监督、检查、评估和指导。
本法规术语与完整定义的双向比对
-/
def check_193bb6ef1ee3_2 : Rule :=
  ⟨"教育督导", "市、县（市、区）人民政府对教育工作进行的监督、检查、评估和指导"⟩
theorem rule_193bb6ef1ee3_2 (e : Review) :
    assess check_193bb6ef1ee3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_193bb6ef1ee3_2.term = .yes ∧
      ((e.description check_193bb6ef1ee3_2.meaning = .yes ∧ e.usage check_193bb6ef1ee3_2.term = .no) ∨
       (e.description check_193bb6ef1ee3_2.meaning = .no ∧ e.usage check_193bb6ef1ee3_2.term = .yes)) :=
  conflict_iff check_193bb6ef1ee3_2 e
example : tests check_193bb6ef1ee3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第二条（节选）　本条例所称烟草专卖品是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_9a2180065b06_2 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_9a2180065b06_2 (e : Review) :
    assess check_9a2180065b06_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9a2180065b06_2.term = .yes ∧
      ((e.description check_9a2180065b06_2.meaning = .yes ∧ e.usage check_9a2180065b06_2.term = .no) ∨
       (e.description check_9a2180065b06_2.meaning = .no ∧ e.usage check_9a2180065b06_2.term = .yes)) :=
  conflict_iff check_9a2180065b06_2 e
example : tests check_9a2180065b06_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
