import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十一条（节选）　生活垃圾应当按照下列规定分类收集、运输：（一）不得将已分类的生活垃圾混合收集、运输；（二）可回收物、有害垃圾和大件生活垃圾实行预约或者定期收集、运输，由投放人或者管理责任人与收集单位、运输单位协商确定收集、运输时间；（三）厨余垃圾和其他垃圾实行定时定点收集、运输，日产日清；（四）收集单位使用具有分类收集功能的全密闭运输工具分类收集，保持收集设施和周边环境卫生整洁；（五）运输单位使用全密闭自动卸载车辆分类运输，并在车辆显著位置标示生活垃圾类别；（六）收集单位、运输单位规范处理收集、运输过程中产生的污染物，不得丢弃、遗撒生活垃圾或者滴漏污水；（七）收集单位、运输单位在管理台账中，如实记录收集、运输的生活垃圾来源、类别、数量、去向等情况；（八）法律法规的其他规定。
按项核对办理要求
-/
def check_b6a3b6533ec8_21 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类收集、运输：", .duty, ["不得将已分类的生活垃圾混合收集、运输", "可回收物、有害垃圾和大件生活垃圾实行预约或者定期收集、运输，由投放人或者管理责任人与收集单位、运输单位协商确定收集、运输时间", "厨余垃圾和其他垃圾实行定时定点收集、运输，日产日清", "收集单位使用具有分类收集功能的全密闭运输工具分类收集，保持收集设施和周边环境卫生整洁", "运输单位使用全密闭自动卸载车辆分类运输，并在车辆显著位置标示生活垃圾类别", "收集单位、运输单位规范处理收集、运输过程中产生的污染物，不得丢弃、遗撒生活垃圾或者滴漏污水", "收集单位、运输单位在管理台账中，如实记录收集、运输的生活垃圾来源、类别、数量、去向等情况", "法律法规的其他规定"]⟩
theorem rule_b6a3b6533ec8_21 (i : Nat) (e : Evidence) :
    review check_b6a3b6533ec8_21 i e = positive check_b6a3b6533ec8_21.mode ↔
    e.scope check_b6a3b6533ec8_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6a3b6533ec8_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6a3b6533ec8_21 i e
example : tests check_b6a3b6533ec8_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十四条（节选）　维护商贸文明，遵守下列规范：（一）诚实守信，维护市场秩序，自觉履行法定和约定义务；（二）保证质量，不作虚假宣传，不销售假冒伪劣商品；（三）履行责任区清扫保洁及文明管理责任；（四）保护消费者合法权益，不泄露消费者个人信息；（五）其他维护商贸文明的行为规范。
按项核对办理规定
-/
def check_5414b83900be_14 : Rule :=
  ⟨"维护商贸文明，遵守下列规范：", .standard, ["诚实守信，维护市场秩序，自觉履行法定和约定义务", "保证质量，不作虚假宣传，不销售假冒伪劣商品", "履行责任区清扫保洁及文明管理责任", "保护消费者合法权益，不泄露消费者个人信息", "其他维护商贸文明的行为规范"]⟩
theorem rule_5414b83900be_14 (i : Nat) (e : Evidence) :
    review check_5414b83900be_14 i e = positive check_5414b83900be_14.mode ↔
    e.scope check_5414b83900be_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5414b83900be_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5414b83900be_14 i e
example : tests check_5414b83900be_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十五条（节选）　维护乡村文明，遵守下列规范：（一）保持房前屋后整洁，有序堆放农具、土石、柴草等杂物；（二）保持厕所和圈舍卫生，按照规定做好污水和生活垃圾处理；（三）遵守交通安全规定，不在公路上打场晒粮；（四）科学处置农作物秸秆等废弃物，不露天焚烧；（五）其他维护乡村文明的行为规范。
按项核对办理规定
-/
def check_5414b83900be_15 : Rule :=
  ⟨"维护乡村文明，遵守下列规范：", .standard, ["保持房前屋后整洁，有序堆放农具、土石、柴草等杂物", "保持厕所和圈舍卫生，按照规定做好污水和生活垃圾处理", "遵守交通安全规定，不在公路上打场晒粮", "科学处置农作物秸秆等废弃物，不露天焚烧", "其他维护乡村文明的行为规范"]⟩
theorem rule_5414b83900be_15 (i : Nat) (e : Evidence) :
    review check_5414b83900be_15 i e = positive check_5414b83900be_15.mode ↔
    e.scope check_5414b83900be_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5414b83900be_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5414b83900be_15 i e
example : tests check_5414b83900be_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十四条（节选）　建设项目应当按照下列要求建设海绵城市设施：（一）建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力；（二）道路、广场和停车场改变雨水快排、直排方式，增强对雨水的消纳功能；（三）公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝实施雨污分流，科学布局雨水调蓄设施和利用设施，提高内涝防治水平；（五）城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（六）公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施；（七）工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施。
按项核对办理要求
-/
def check_e854c666f069_14 : Rule :=
  ⟨"建设项目应当按照下列要求建设海绵城市设施：", .duty, ["建筑与小区按照低影响开发要求规划建设雨水系统，提高对雨水的积存和滞蓄能力", "道路、广场和停车场改变雨水快排、直排方式，增强对雨水的消纳功能", "公园和绿地采取低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝实施雨污分流，科学布局雨水调蓄设施和利用设施，提高内涝防治水平", "城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "公共服务设施减少硬质铺装面积，根据需要配套建设雨水收集利用设施", "工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_e854c666f069_14 (i : Nat) (e : Evidence) :
    review check_e854c666f069_14 i e = positive check_e854c666f069_14.mode ↔
    e.scope check_e854c666f069_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e854c666f069_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e854c666f069_14 i e
example : tests check_e854c666f069_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
