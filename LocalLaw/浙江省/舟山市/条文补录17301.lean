import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三条（节选）　本条例所称船舶污染物，是指船舶及其有关作业活动产生的可能对环境造成污染损害的物质，包括船舶垃圾、生活污水、含油污水、残油（油泥）、含有毒有害液体物质污水、废气、噪声等。
地方用语在完整释义下的个案归类
-/
def check_490b523c692c_3 : Rule :=
  ⟨"船舶污染物", "船舶及其有关作业活动产生的可能对环境造成污染损害的物质，包括船舶垃圾、生活污水、含油污水、残油（油泥）、含有毒有害液体物质污水、废气、噪声等"⟩
theorem rule_490b523c692c_3 (e : Review) :
    assess check_490b523c692c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_490b523c692c_3.term = .yes ∧
      ((e.description check_490b523c692c_3.meaning = .yes ∧ e.usage check_490b523c692c_3.term = .no) ∨
       (e.description check_490b523c692c_3.meaning = .no ∧ e.usage check_490b523c692c_3.term = .yes)) :=
  conflict_iff check_490b523c692c_3 e
example : tests check_490b523c692c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第二条（节选）　本条例所称电梯，是指按照国家规定的特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等，杂物电梯除外。
地方用语在完整释义下的个案归类
-/
def check_c08b5b96b71b_2 : Rule :=
  ⟨"电梯", "按照国家规定的特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等，杂物电梯除外"⟩
theorem rule_c08b5b96b71b_2 (e : Review) :
    assess check_c08b5b96b71b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c08b5b96b71b_2.term = .yes ∧
      ((e.description check_c08b5b96b71b_2.meaning = .yes ∧ e.usage check_c08b5b96b71b_2.term = .no) ∨
       (e.description check_c08b5b96b71b_2.meaning = .no ∧ e.usage check_c08b5b96b71b_2.term = .yes)) :=
  conflict_iff check_c08b5b96b71b_2 e
example : tests check_c08b5b96b71b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第四十八条（节选）　本条例所称公众聚集场所，是指学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、网吧、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等场所。
地方用语在完整释义下的个案归类
-/
def check_c08b5b96b71b_48 : Rule :=
  ⟨"公众聚集场所", "学校、幼儿园、医疗机构、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、网吧、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等场所"⟩
theorem rule_c08b5b96b71b_48 (e : Review) :
    assess check_c08b5b96b71b_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c08b5b96b71b_48.term = .yes ∧
      ((e.description check_c08b5b96b71b_48.meaning = .yes ∧ e.usage check_c08b5b96b71b_48.term = .no) ∨
       (e.description check_c08b5b96b71b_48.meaning = .no ∧ e.usage check_c08b5b96b71b_48.term = .yes)) :=
  conflict_iff check_c08b5b96b71b_48 e
example : tests check_c08b5b96b71b_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三条（节选）　本条例所称网格,是指在城乡社区、行政村以及其他特定区域之内划分,覆盖所辖空间、组织、人群,集成治理事项、资源、力量等要素的基层服务管理单元。
地方用语在完整释义下的个案归类
-/
def check_17ccaf099dbb_3 : Rule :=
  ⟨"网格", "在城乡社区、行政村以及其他特定区域之内划分,覆盖所辖空间、组织、人群,集成治理事项、资源、力量等要素的基层服务管理单元"⟩
theorem rule_17ccaf099dbb_3 (e : Review) :
    assess check_17ccaf099dbb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17ccaf099dbb_3.term = .yes ∧
      ((e.description check_17ccaf099dbb_3.meaning = .yes ∧ e.usage check_17ccaf099dbb_3.term = .no) ∨
       (e.description check_17ccaf099dbb_3.meaning = .no ∧ e.usage check_17ccaf099dbb_3.term = .yes)) :=
  conflict_iff check_17ccaf099dbb_3 e
example : tests check_17ccaf099dbb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
