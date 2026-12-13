import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十条（节选）　农村（社区）生活垃圾产生者和垃圾分拣员或者垃圾收集、运输经营者应当按照以下“二次四分法”的规定分类投放生活垃圾：（一）生活垃圾产生者应当以是否易腐烂为标准，将生活垃圾初步分为会烂和不会烂两类，分别投放至相应的垃圾收集容器内；（二）垃圾分拣员或者垃圾收集、运输经营者应当对不会烂垃圾，以能否回收和是否有害为标准进行二次分类，细分为可回收物、有害垃圾和其他垃圾，分别投放至规定的收集容器内或者集中存放点。
按项核对办理要求
-/
def check_d597e9f794cd_10 : Rule :=
  ⟨"农村（社区）生活垃圾产生者和垃圾分拣员或者垃圾收集、运输经营者应当按照以下“二次四分法”的规定分类投放生活垃圾：", .duty, ["生活垃圾产生者应当以是否易腐烂为标准，将生活垃圾初步分为会烂和不会烂两类，分别投放至相应的垃圾收集容器内", "垃圾分拣员或者垃圾收集、运输经营者应当对不会烂垃圾，以能否回收和是否有害为标准进行二次分类，细分为可回收物、有害垃圾和其他垃圾，分别投放至规定的收集容器内或者集中存放点"]⟩
theorem rule_d597e9f794cd_10 (i : Nat) (e : Evidence) :
    review check_d597e9f794cd_10 i e = positive check_d597e9f794cd_10.mode ↔
    e.scope check_d597e9f794cd_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d597e9f794cd_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d597e9f794cd_10 i e
example : tests check_d597e9f794cd_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十一条（节选）　农村生活垃圾初步分类投放责任人依照下列规定确定：（一）村（社区）内的办公、生产经营场所生活垃圾的分类投放，单位或者生产经营者为责任人；（二）村（居）民住宅及其房前屋后生活垃圾的分类投放，房屋所有权人、管理人或者实际使用人为责任人；（三）村（社区）范围内的道路、公园、公共绿地等公共区域或者公共场所生活垃圾的分类投放，村（居）民委员会或者其委托的管理人为责任人；（四）村（社区）施工现场生活垃圾的分类投放，施工单位为责任人。
按项核对办理规定
-/
def check_d597e9f794cd_11 : Rule :=
  ⟨"农村生活垃圾初步分类投放责任人依照下列规定确定：", .standard, ["村（社区）内的办公、生产经营场所生活垃圾的分类投放，单位或者生产经营者为责任人", "村（居）民住宅及其房前屋后生活垃圾的分类投放，房屋所有权人、管理人或者实际使用人为责任人", "村（社区）范围内的道路、公园、公共绿地等公共区域或者公共场所生活垃圾的分类投放，村（居）民委员会或者其委托的管理人为责任人", "村（社区）施工现场生活垃圾的分类投放，施工单位为责任人"]⟩
theorem rule_d597e9f794cd_11 (i : Nat) (e : Evidence) :
    review check_d597e9f794cd_11 i e = positive check_d597e9f794cd_11.mode ↔
    e.scope check_d597e9f794cd_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d597e9f794cd_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d597e9f794cd_11 i e
example : tests check_d597e9f794cd_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四条（节选）　市人民代表大会及其常务委员会依法可以就城乡建设与管理、环境保护、历史文化保护等方面的下列事项制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本市的实际情况作具体规定的事项；（二）法律规定由地方性法规作出规定的事项；（三）属于本市地方性事务需要制定地方性法规的事项；（四）除《中华人民共和国立法法》第八条规定的事项外，其他尚未制定法律或者行政法规，且本省人民代表大会及其常务委员会也尚未制定地方性法规的事项；（五）依法有权规定的其他事项。
按项核对地方立法事项
-/
def check_9b09218cc756_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会依法可以就城乡建设与管理、环境保护、历史文化保护等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规的规定，需要根据本市的实际情况作具体规定的事项", "法律规定由地方性法规作出规定的事项", "属于本市地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第八条规定的事项外，其他尚未制定法律或者行政法规，且本省人民代表大会及其常务委员会也尚未制定地方性法规的事项", "依法有权规定的其他事项"]⟩
theorem rule_9b09218cc756_4 (i : Nat) (e : Evidence) :
    review check_9b09218cc756_4 i e = positive check_9b09218cc756_4.mode ↔
    e.scope check_9b09218cc756_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b09218cc756_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b09218cc756_4 i e
example : tests check_9b09218cc756_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十七条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:（一）就地方性法规草案或者草案修改稿征求有关代表的意见;（二）按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见;（三）必要时,组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_9b09218cc756_37 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见", "必要时,组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_9b09218cc756_37 (i : Nat) (e : Evidence) :
    review check_9b09218cc756_37 i e = positive check_9b09218cc756_37.mode ↔
    e.scope check_9b09218cc756_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b09218cc756_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b09218cc756_37 i e
example : tests check_9b09218cc756_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十条（节选）　婺剧保护传承对象，包括下列具有历史、文学、美学、艺术价值的婺剧传统文化表现形式和相关设施、实物：（一）婺剧的代表性剧目、剧本曲谱、声腔音乐、表演艺术等；（二）与婺剧相关的脸谱、服装、乐器、道具等制作技艺及其载体；（三）与婺剧相关的建筑场所、文献档案、音像资料等；（四）其他与婺剧相关的保护传承对象。
按项核对列明范围
-/
def check_cf9ac6fcf076_10 : Rule :=
  ⟨"婺剧保护传承对象，包括下列具有历史、文学、美学、艺术价值的婺剧传统文化表现形式和相关设施、实物：", .includeItem, ["婺剧的代表性剧目、剧本曲谱、声腔音乐、表演艺术等", "与婺剧相关的脸谱、服装、乐器、道具等制作技艺及其载体", "与婺剧相关的建筑场所、文献档案、音像资料等", "其他与婺剧相关的保护传承对象"]⟩
theorem rule_cf9ac6fcf076_10 (i : Nat) (e : Evidence) :
    review check_cf9ac6fcf076_10 i e = positive check_cf9ac6fcf076_10.mode ↔
    e.scope check_cf9ac6fcf076_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf9ac6fcf076_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf9ac6fcf076_10 i e
example : tests check_cf9ac6fcf076_10 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十五条（节选）　各级人民政府及有关部门、单位应当科学规划、合理布局、建设完善下列设备设施：（一）公交站牌、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）自动体外除颤仪、母婴室等便利设备设施；（五）公共厕所、垃圾分类投放收集设施等环卫设施；（六）广告栏、宣传栏等公益广告宣传设施；（七）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名标志设施；（八）其他与文明行为促进有关的设备设施。
按项核对办理要求
-/
def check_801df106f9dd_25 : Rule :=
  ⟨"各级人民政府及有关部门、单位应当科学规划、合理布局、建设完善下列设备设施：", .duty, ["公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "自动体外除颤仪、母婴室等便利设备设施", "公共厕所、垃圾分类投放收集设施等环卫设施", "广告栏、宣传栏等公益广告宣传设施", "行政区划、自然地理、居住小区、街道、楼宇、门牌等地名标志设施", "其他与文明行为促进有关的设备设施"]⟩
theorem rule_801df106f9dd_25 (i : Nat) (e : Evidence) :
    review check_801df106f9dd_25 i e = positive check_801df106f9dd_25.mode ↔
    e.scope check_801df106f9dd_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_801df106f9dd_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_801df106f9dd_25 i e
example : tests check_801df106f9dd_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
