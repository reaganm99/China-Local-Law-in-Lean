import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十三条（节选）　本实施办法所称的公路附属设施，是指公路的防护、排水、养护、管理、服务、交通安全、监控、通信、收费、绿化等设施、设备以及专用建筑物、构筑物等。
地方文件明列术语与完整释义
-/
def check_2767d51d3de0_53 : Rule :=
  ⟨"公路附属设施", "公路的防护、排水、养护、管理、服务、交通安全、监控、通信、收费、绿化等设施、设备以及专用建筑物、构筑物等"⟩
theorem rule_2767d51d3de0_53 (e : Review) :
    assess check_2767d51d3de0_53 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2767d51d3de0_53.term = .yes ∧
      ((e.description check_2767d51d3de0_53.meaning = .yes ∧ e.usage check_2767d51d3de0_53.term = .no) ∨
       (e.description check_2767d51d3de0_53.meaning = .no ∧ e.usage check_2767d51d3de0_53.term = .yes)) :=
  conflict_iff check_2767d51d3de0_53 e
example : tests check_2767d51d3de0_53 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第五十四条（节选）　本实施办法所称的公路突发事件，是指因自然灾害、事故灾难、公共卫生事件和社会安全事件等造成公路损毁、交通中断或严重堵塞，需要采取应急措施予以处置的事件。
地方文件明列术语与完整释义
-/
def check_2767d51d3de0_54 : Rule :=
  ⟨"公路突发事件", "因自然灾害、事故灾难、公共卫生事件和社会安全事件等造成公路损毁、交通中断或严重堵塞，需要采取应急措施予以处置的事件"⟩
theorem rule_2767d51d3de0_54 (e : Review) :
    assess check_2767d51d3de0_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2767d51d3de0_54.term = .yes ∧
      ((e.description check_2767d51d3de0_54.meaning = .yes ∧ e.usage check_2767d51d3de0_54.term = .no) ∨
       (e.description check_2767d51d3de0_54.meaning = .no ∧ e.usage check_2767d51d3de0_54.term = .yes)) :=
  conflict_iff check_2767d51d3de0_54 e
example : tests check_2767d51d3de0_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第五十六条（节选）　本条例所称办案机关，是指办理诉讼案件的侦查机关、检察机关、审判机关。
地方文件明列术语与完整释义
-/
def check_7268988f6dfc_56 : Rule :=
  ⟨"办案机关", "办理诉讼案件的侦查机关、检察机关、审判机关"⟩
theorem rule_7268988f6dfc_56 (e : Review) :
    assess check_7268988f6dfc_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7268988f6dfc_56.term = .yes ∧
      ((e.description check_7268988f6dfc_56.meaning = .yes ∧ e.usage check_7268988f6dfc_56.term = .no) ∨
       (e.description check_7268988f6dfc_56.meaning = .no ∧ e.usage check_7268988f6dfc_56.term = .yes)) :=
  conflict_iff check_7268988f6dfc_56 e
example : tests check_7268988f6dfc_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三条（节选）　本条例所称规范性文件，是指地方各级人民代表大会、县级以上地方各级人民代表大会常务委员会，地方各级人民政府、监察委员会、人民法院、人民检察院（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件。
地方文件明列术语与完整释义
-/
def check_7247cfc6f78e_3 : Rule :=
  ⟨"规范性文件", "地方各级人民代表大会、县级以上地方各级人民代表大会常务委员会，地方各级人民政府、监察委员会、人民法院、人民检察院（以下称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，可以反复适用的文件"⟩
theorem rule_7247cfc6f78e_3 (e : Review) :
    assess check_7247cfc6f78e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7247cfc6f78e_3.term = .yes ∧
      ((e.description check_7247cfc6f78e_3.meaning = .yes ∧ e.usage check_7247cfc6f78e_3.term = .no) ∨
       (e.description check_7247cfc6f78e_3.meaning = .no ∧ e.usage check_7247cfc6f78e_3.term = .yes)) :=
  conflict_iff check_7247cfc6f78e_3 e
example : tests check_7247cfc6f78e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第三十一条（节选）　（三）主要林木是指按照《中华人民共和国种子法》规定，由国务院林业草原主管部门确定并公布的主要林木，以及省人民政府林业草原主管部门补充公布的主要林木。
地方文件明列术语与完整释义
-/
def check_87c33af3c91a_31 : Rule :=
  ⟨"主要林木", "按照《中华人民共和国种子法》规定，由国务院林业草原主管部门确定并公布的主要林木，以及省人民政府林业草原主管部门补充公布的主要林木"⟩
theorem rule_87c33af3c91a_31 (e : Review) :
    assess check_87c33af3c91a_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_87c33af3c91a_31.term = .yes ∧
      ((e.description check_87c33af3c91a_31.meaning = .yes ∧ e.usage check_87c33af3c91a_31.term = .no) ∨
       (e.description check_87c33af3c91a_31.meaning = .no ∧ e.usage check_87c33af3c91a_31.term = .yes)) :=
  conflict_iff check_87c33af3c91a_31 e
example : tests check_87c33af3c91a_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第四条（节选）　本条例所称净空保护区域，是指为保障民用航空器起飞、降落安全，按照民用机场净空障碍物限制图的要求划定的空间范围。
地方文件明列术语与完整释义
-/
def check_1547c0c6a78f_4 : Rule :=
  ⟨"净空保护区域", "为保障民用航空器起飞、降落安全，按照民用机场净空障碍物限制图的要求划定的空间范围"⟩
theorem rule_1547c0c6a78f_4 (e : Review) :
    assess check_1547c0c6a78f_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1547c0c6a78f_4.term = .yes ∧
      ((e.description check_1547c0c6a78f_4.meaning = .yes ∧ e.usage check_1547c0c6a78f_4.term = .no) ∨
       (e.description check_1547c0c6a78f_4.meaning = .no ∧ e.usage check_1547c0c6a78f_4.term = .yes)) :=
  conflict_iff check_1547c0c6a78f_4 e
example : tests check_1547c0c6a78f_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二条（节选）　本条例所称航道，是指四川省行政区域内的江河、湖泊等水域中可以供船舶通航的通道，包括通航建筑物、航道整治建筑物和航标等航道设施。
地方文件明列术语与完整释义
-/
def check_ffaa3a4b6ce0_2 : Rule :=
  ⟨"航道", "四川省行政区域内的江河、湖泊等水域中可以供船舶通航的通道，包括通航建筑物、航道整治建筑物和航标等航道设施"⟩
theorem rule_ffaa3a4b6ce0_2 (e : Review) :
    assess check_ffaa3a4b6ce0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ffaa3a4b6ce0_2.term = .yes ∧
      ((e.description check_ffaa3a4b6ce0_2.meaning = .yes ∧ e.usage check_ffaa3a4b6ce0_2.term = .no) ∨
       (e.description check_ffaa3a4b6ce0_2.meaning = .no ∧ e.usage check_ffaa3a4b6ce0_2.term = .yes)) :=
  conflict_iff check_ffaa3a4b6ce0_2 e
example : tests check_ffaa3a4b6ce0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
