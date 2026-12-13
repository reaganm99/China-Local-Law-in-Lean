import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第八条（节选）　主任会议根据实际需要或者市人民政府、市人民法院、市人民检察院的建议，可以适当调整执法检查计划。
可选行为记录
-/
def check_f1fee392650e_8 : Rule :=
  ⟨"主任会议根据实际需要或者市人民政府、市人民法院、市人民检察院的建议，", "适当调整执法检查计划", .ordinary⟩
theorem rule_f1fee392650e_8 (e : Evidence) :
    (review check_f1fee392650e_8 e = success check_f1fee392650e_8.mode ↔
      e.scope check_f1fee392650e_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f1fee392650e_8 e = .yes ∧ e.actionRecord check_f1fee392650e_8.action = .yes) ∧
    (review check_f1fee392650e_8 e = .unused ↔
      e.scope check_f1fee392650e_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f1fee392650e_8 e, unused_iff check_f1fee392650e_8 e⟩
example : tests check_f1fee392650e_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十二条（节选）　实施全国统一的市场准入负面清单制度，清单以外的行业、领域、业务等，各类市场主体均可以依法平等进入。
可选行为记录
-/
def check_aafa900937ca_12 : Rule :=
  ⟨"实施全国统一的市场准入负面清单制度，清单以外的行业、领域、业务等，各类市场主体均", "依法平等进入", .ordinary⟩
theorem rule_aafa900937ca_12 (e : Evidence) :
    (review check_aafa900937ca_12 e = success check_aafa900937ca_12.mode ↔
      e.scope check_aafa900937ca_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aafa900937ca_12 e = .yes ∧ e.actionRecord check_aafa900937ca_12.action = .yes) ∧
    (review check_aafa900937ca_12 e = .unused ↔
      e.scope check_aafa900937ca_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aafa900937ca_12 e, unused_iff check_aafa900937ca_12 e⟩
example : tests check_aafa900937ca_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十五条（节选）　市人民政府、各专门委员会、常务委员会组成人员五人以上联名，可以向常务委员会提出法规解释要求或者提出相关法规案。
可选行为记录
-/
def check_13842227fe27_55 : Rule :=
  ⟨"市人民政府、各专门委员会、常务委员会组成人员五人以上联名，", "向常务委员会提出法规解释要求或者提出相关法规案", .ordinary⟩
theorem rule_13842227fe27_55 (e : Evidence) :
    (review check_13842227fe27_55 e = success check_13842227fe27_55.mode ↔
      e.scope check_13842227fe27_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_13842227fe27_55 e = .yes ∧ e.actionRecord check_13842227fe27_55.action = .yes) ∧
    (review check_13842227fe27_55 e = .unused ↔
      e.scope check_13842227fe27_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_13842227fe27_55 e, unused_iff check_13842227fe27_55 e⟩
example : tests check_13842227fe27_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十九条（节选）　本市行政区域内的国家级历史文化名城都江堰和省级历史文化名城崇州、邛崃、新都相应历史城区的景观风貌保护，可以参照本条例第五章规定执行。
可选行为记录
-/
def check_9bd4cf5abcf3_59 : Rule :=
  ⟨"本市行政区域内的国家级历史文化名城都江堰和省级历史文化名城崇州、邛崃、新都相应历史城区的景观风貌保护，", "参照本条例第五章规定执行", .ordinary⟩
theorem rule_9bd4cf5abcf3_59 (e : Evidence) :
    (review check_9bd4cf5abcf3_59 e = success check_9bd4cf5abcf3_59.mode ↔
      e.scope check_9bd4cf5abcf3_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9bd4cf5abcf3_59 e = .yes ∧ e.actionRecord check_9bd4cf5abcf3_59.action = .yes) ∧
    (review check_9bd4cf5abcf3_59 e = .unused ↔
      e.scope check_9bd4cf5abcf3_59.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9bd4cf5abcf3_59 e, unused_iff check_9bd4cf5abcf3_59 e⟩
example : tests check_9bd4cf5abcf3_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第十七条（节选）　古遗址、古墓葬、古建筑、石窟寺以及石刻、壁画、近现代重要史迹和代表性建筑等不可移动文物，可以根据其历史、艺术、科学价值，分别申报国家、省级文物保护单位，或者依法确定为市、县级文物保护单位。
可选行为记录
-/
def check_188a14e6b874_17 : Rule :=
  ⟨"古遗址、古墓葬、古建筑、石窟寺以及石刻、壁画、近现代重要史迹和代表性建筑等不可移动文物，", "根据其历史、艺术、科学价值，分别申报国家、省级文物保护单位，或者依法确定为市、县级文物保护单位", .ordinary⟩
theorem rule_188a14e6b874_17 (e : Evidence) :
    (review check_188a14e6b874_17 e = success check_188a14e6b874_17.mode ↔
      e.scope check_188a14e6b874_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_188a14e6b874_17 e = .yes ∧ e.actionRecord check_188a14e6b874_17.action = .yes) ∧
    (review check_188a14e6b874_17 e = .unused ↔
      e.scope check_188a14e6b874_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_188a14e6b874_17 e, unused_iff check_188a14e6b874_17 e⟩
example : tests check_188a14e6b874_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十四条（节选）　有条件的物业服务人可以根据业主委托开展养老、托幼、家政、文化、健康等定制化和个性化特约服务，服务报酬由业主和物业服务人协商确定。
可选行为记录
-/
def check_82d30cd49249_54 : Rule :=
  ⟨"有条件的物业服务人", "根据业主委托开展养老、托幼、家政、文化、健康等定制化和个性化特约服务，服务报酬由业主和物业服务人协商确定", .ordinary⟩
theorem rule_82d30cd49249_54 (e : Evidence) :
    (review check_82d30cd49249_54 e = success check_82d30cd49249_54.mode ↔
      e.scope check_82d30cd49249_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82d30cd49249_54 e = .yes ∧ e.actionRecord check_82d30cd49249_54.action = .yes) ∧
    (review check_82d30cd49249_54 e = .unused ↔
      e.scope check_82d30cd49249_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82d30cd49249_54 e, unused_iff check_82d30cd49249_54 e⟩
example : tests check_82d30cd49249_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十八条（节选）　各类科学技术研究开发机构按照国家、省和市的有关规定享有研究开发、生产经营、经费使用、机构设置、劳动分配、人事管理等方面的自主权，可以根据实际需要优化项目经费管理，合理调整经费的支出结构，扩大人力资源费的支出比例。
可选行为记录
-/
def check_dc9e860d555c_18 : Rule :=
  ⟨"各类科学技术研究开发机构按照国家、省和市的有关规定享有研究开发、生产经营、经费使用、机构设置、劳动分配、人事管理等方面的自主权，", "根据实际需要优化项目经费管理，合理调整经费的支出结构，扩大人力资源费的支出比例", .ordinary⟩
theorem rule_dc9e860d555c_18 (e : Evidence) :
    (review check_dc9e860d555c_18 e = success check_dc9e860d555c_18.mode ↔
      e.scope check_dc9e860d555c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dc9e860d555c_18 e = .yes ∧ e.actionRecord check_dc9e860d555c_18.action = .yes) ∧
    (review check_dc9e860d555c_18 e = .unused ↔
      e.scope check_dc9e860d555c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dc9e860d555c_18 e, unused_iff check_dc9e860d555c_18 e⟩
example : tests check_dc9e860d555c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第二十七条（节选）　对监督中发现的问题，可以《行政执法监督检查建议书》通知该行政执法机关自行纠正，或者以《行政执法监督检查决定书》直接进行处理。
可选行为记录
-/
def check_007131cf00a5_27 : Rule :=
  ⟨"对监督中发现的问题，", "《行政执法监督检查建议书》通知该行政执法机关自行纠正，或者以《行政执法监督检查决定书》直接进行处理", .ordinary⟩
theorem rule_007131cf00a5_27 (e : Evidence) :
    (review check_007131cf00a5_27 e = success check_007131cf00a5_27.mode ↔
      e.scope check_007131cf00a5_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_007131cf00a5_27 e = .yes ∧ e.actionRecord check_007131cf00a5_27.action = .yes) ∧
    (review check_007131cf00a5_27 e = .unused ↔
      e.scope check_007131cf00a5_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_007131cf00a5_27 e, unused_iff check_007131cf00a5_27 e⟩
example : tests check_007131cf00a5_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
