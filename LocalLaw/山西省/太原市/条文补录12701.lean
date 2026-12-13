import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第三条（节选）　本办法所称体育设施，是指由国家或者社会投资兴建，用于体育训练、比赛、教学和健身活动的场地、建筑物及其配套设备。
本法规术语与完整定义的双向比对
-/
def check_4d6bf2d4a39f_3 : Rule :=
  ⟨"体育设施", "由国家或者社会投资兴建，用于体育训练、比赛、教学和健身活动的场地、建筑物及其配套设备"⟩
theorem rule_4d6bf2d4a39f_3 (e : Review) :
    assess check_4d6bf2d4a39f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d6bf2d4a39f_3.term = .yes ∧
      ((e.description check_4d6bf2d4a39f_3.meaning = .yes ∧ e.usage check_4d6bf2d4a39f_3.term = .no) ∨
       (e.description check_4d6bf2d4a39f_3.meaning = .no ∧ e.usage check_4d6bf2d4a39f_3.term = .yes)) :=
  conflict_iff check_4d6bf2d4a39f_3 e
example : tests check_4d6bf2d4a39f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第三条（节选）　本办法所称商业网点，是指专门从事商品交换和经营性服务的固定性零售场所、批发场所、服务场所、仓储场所和集市贸易场所。
本法规术语与完整定义的双向比对
-/
def check_8a78364c442b_3 : Rule :=
  ⟨"商业网点", "专门从事商品交换和经营性服务的固定性零售场所、批发场所、服务场所、仓储场所和集市贸易场所"⟩
theorem rule_8a78364c442b_3 (e : Review) :
    assess check_8a78364c442b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8a78364c442b_3.term = .yes ∧
      ((e.description check_8a78364c442b_3.meaning = .yes ∧ e.usage check_8a78364c442b_3.term = .no) ∨
       (e.description check_8a78364c442b_3.meaning = .no ∧ e.usage check_8a78364c442b_3.term = .yes)) :=
  conflict_iff check_8a78364c442b_3 e
example : tests check_8a78364c442b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三条（节选）　本办法所称城市供水是指城市公共供水、自建设施供水和二次供水。
本法规术语与完整定义的双向比对
-/
def check_ab59f7882512_3 : Rule :=
  ⟨"城市供水", "城市公共供水、自建设施供水和二次供水"⟩
theorem rule_ab59f7882512_3 (e : Review) :
    assess check_ab59f7882512_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab59f7882512_3.term = .yes ∧
      ((e.description check_ab59f7882512_3.meaning = .yes ∧ e.usage check_ab59f7882512_3.term = .no) ∨
       (e.description check_ab59f7882512_3.meaning = .no ∧ e.usage check_ab59f7882512_3.term = .yes)) :=
  conflict_iff check_ab59f7882512_3 e
example : tests check_ab59f7882512_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二条（节选）　本条例所称城市桥梁，是指连接或者跨越城市道路供车辆、行人通行，具备一定技术条件的跨河桥、立交桥、高架桥、涵洞、地下通道、人行天桥及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_51625aff058f_2 : Rule :=
  ⟨"城市桥梁", "连接或者跨越城市道路供车辆、行人通行，具备一定技术条件的跨河桥、立交桥、高架桥、涵洞、地下通道、人行天桥及其附属设施"⟩
theorem rule_51625aff058f_2 (e : Review) :
    assess check_51625aff058f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_51625aff058f_2.term = .yes ∧
      ((e.description check_51625aff058f_2.meaning = .yes ∧ e.usage check_51625aff058f_2.term = .no) ∨
       (e.description check_51625aff058f_2.meaning = .no ∧ e.usage check_51625aff058f_2.term = .yes)) :=
  conflict_iff check_51625aff058f_2 e
example : tests check_51625aff058f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二条（节选）　本条例所称天然林是指未经人为措施而自然起源的森林、林木和灌木丛，包括天然次生林。
本法规术语与完整定义的双向比对
-/
def check_66330a78c297_2 : Rule :=
  ⟨"天然林", "未经人为措施而自然起源的森林、林木和灌木丛，包括天然次生林"⟩
theorem rule_66330a78c297_2 (e : Review) :
    assess check_66330a78c297_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_66330a78c297_2.term = .yes ∧
      ((e.description check_66330a78c297_2.meaning = .yes ∧ e.usage check_66330a78c297_2.term = .no) ∨
       (e.description check_66330a78c297_2.meaning = .no ∧ e.usage check_66330a78c297_2.term = .yes)) :=
  conflict_iff check_66330a78c297_2 e
example : tests check_66330a78c297_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第三条（节选）　本条例所称电动自行车，是指以蓄电池作为辅助能源，具有两个车轮，能实现人力骑行、电动或者电助动功能，符合国家安全技术标准的非机动车。
本法规术语与完整定义的双向比对
-/
def check_034014c7c57e_3 : Rule :=
  ⟨"电动自行车", "以蓄电池作为辅助能源，具有两个车轮，能实现人力骑行、电动或者电助动功能，符合国家安全技术标准的非机动车"⟩
theorem rule_034014c7c57e_3 (e : Review) :
    assess check_034014c7c57e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_034014c7c57e_3.term = .yes ∧
      ((e.description check_034014c7c57e_3.meaning = .yes ∧ e.usage check_034014c7c57e_3.term = .no) ∨
       (e.description check_034014c7c57e_3.meaning = .no ∧ e.usage check_034014c7c57e_3.term = .yes)) :=
  conflict_iff check_034014c7c57e_3 e
example : tests check_034014c7c57e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三条（节选）　本条例所称绿色转型，是指以加强生态建设，发展循环经济，培育绿色理念为基础，经济、社会、生态向协调可持续发展模式转变，实现人、自然、社会和谐发展。
本法规术语与完整定义的双向比对
-/
def check_85861e3d6f3a_3 : Rule :=
  ⟨"绿色转型", "以加强生态建设，发展循环经济，培育绿色理念为基础，经济、社会、生态向协调可持续发展模式转变，实现人、自然、社会和谐发展"⟩
theorem rule_85861e3d6f3a_3 (e : Review) :
    assess check_85861e3d6f3a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_85861e3d6f3a_3.term = .yes ∧
      ((e.description check_85861e3d6f3a_3.meaning = .yes ∧ e.usage check_85861e3d6f3a_3.term = .no) ∨
       (e.description check_85861e3d6f3a_3.meaning = .no ∧ e.usage check_85861e3d6f3a_3.term = .yes)) :=
  conflict_iff check_85861e3d6f3a_3 e
example : tests check_85861e3d6f3a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第三条（节选）　本条例所称财政投资评审,是指财政部门依法对财政性投（融）资项目的预算资金使用情况进行评价审查和专项核查。
本法规术语与完整定义的双向比对
-/
def check_e3a1147da111_3 : Rule :=
  ⟨"财政投资评审", "财政部门依法对财政性投（融）资项目的预算资金使用情况进行评价审查和专项核查"⟩
theorem rule_e3a1147da111_3 (e : Review) :
    assess check_e3a1147da111_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e3a1147da111_3.term = .yes ∧
      ((e.description check_e3a1147da111_3.meaning = .yes ∧ e.usage check_e3a1147da111_3.term = .no) ∨
       (e.description check_e3a1147da111_3.meaning = .no ∧ e.usage check_e3a1147da111_3.term = .yes)) :=
  conflict_iff check_e3a1147da111_3 e
example : tests check_e3a1147da111_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
