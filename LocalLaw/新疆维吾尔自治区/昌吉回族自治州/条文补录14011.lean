import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十五条（节选）　城乡容貌和环境卫生责任区的责任人应当履行下列义务：（一）按规定配备环境卫生设施，并保持整洁、完好；（二）保持责任区容貌和环境卫生整洁有序，按照规定扫雪除冰；（三）对责任区内违反城乡容貌和环境卫生管理规定的行为予以劝阻、制止，并向城乡容貌和环境卫生主管部门报告。
逐项要求的履行记录
-/
def check_9c2b5acbd204_35 : Rule :=
  ⟨"城乡容貌和环境卫生责任区的责任人应当履行下列义务：", .duty, ["按规定配备环境卫生设施，并保持整洁、完好", "保持责任区容貌和环境卫生整洁有序，按照规定扫雪除冰", "对责任区内违反城乡容貌和环境卫生管理规定的行为予以劝阻、制止，并向城乡容貌和环境卫生主管部门报告"]⟩
theorem rule_9c2b5acbd204_35 (e : Evidence) :
    confirmed check_9c2b5acbd204_35 e = true ↔ e.sameCase = true ∧ e.common check_9c2b5acbd204_35.head = .yes ∧
      (∃ s ∈ check_9c2b5acbd204_35.items, matched check_9c2b5acbd204_35 e s = true) ∧
      (requiresAll check_9c2b5acbd204_35.mode = true → ∀ s ∈ check_9c2b5acbd204_35.items, accounted check_9c2b5acbd204_35 e s = true) :=
  confirmed_iff check_9c2b5acbd204_35 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第八条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处做好下列工作：（一）登记老年人基本信息和养老服务需求；（二）宣传居家养老服务政策，提供居家养老服务信息；（三）定期探访孤寡、残障、失能、空巢、留守等特殊困难老年人，掌握老年人生活基本情况，帮助解决问题；（四）教育和引导村（居）民依法履行赡养、扶养义务；（五）开展互助养老、文体娱乐、志愿服务等活动；（六）国家、自治区规定的其他居家养老服务工作。
列举事项的分项归属
-/
def check_9e806c429d3f_8 : Rule :=
  ⟨"村（居）民委员会协助乡（镇）人民政府、街道办事处做好下列工作：", .candidate, ["登记老年人基本信息和养老服务需求", "宣传居家养老服务政策，提供居家养老服务信息", "定期探访孤寡、残障、失能、空巢、留守等特殊困难老年人，掌握老年人生活基本情况，帮助解决问题", "教育和引导村（居）民依法履行赡养、扶养义务", "开展互助养老、文体娱乐、志愿服务等活动", "国家、自治区规定的其他居家养老服务工作"]⟩
theorem rule_9e806c429d3f_8 (e : Evidence) :
    confirmed check_9e806c429d3f_8 e = true ↔ e.sameCase = true ∧ e.common check_9e806c429d3f_8.head = .yes ∧
      (∃ s ∈ check_9e806c429d3f_8.items, matched check_9e806c429d3f_8 e s = true) ∧
      (requiresAll check_9e806c429d3f_8.mode = true → ∀ s ∈ check_9e806c429d3f_8.items, accounted check_9e806c429d3f_8 e s = true) :=
  confirmed_iff check_9e806c429d3f_8 e
set_option maxRecDepth 4096 in
example : tests check_9e806c429d3f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第九条（节选）　自觉践行以下行为：（一）在公共场所衣着得体，言谈举止端庄稳重；（二）维护环境卫生，爱护公共设施；（三）生活简约适度、绿色低碳出行；（四）文明旅游，遵守景区秩序，爱护文物古迹；（五）其他符合社会公德的行为。
列举事项的分项归属
-/
def check_99fc2cf806ac_9 : Rule :=
  ⟨"自觉践行以下行为：", .candidate, ["在公共场所衣着得体，言谈举止端庄稳重", "维护环境卫生，爱护公共设施", "生活简约适度、绿色低碳出行", "文明旅游，遵守景区秩序，爱护文物古迹", "其他符合社会公德的行为"]⟩
theorem rule_99fc2cf806ac_9 (e : Evidence) :
    confirmed check_99fc2cf806ac_9 e = true ↔ e.sameCase = true ∧ e.common check_99fc2cf806ac_9.head = .yes ∧
      (∃ s ∈ check_99fc2cf806ac_9.items, matched check_99fc2cf806ac_9 e s = true) ∧
      (requiresAll check_99fc2cf806ac_9.mode = true → ∀ s ∈ check_99fc2cf806ac_9.items, accounted check_99fc2cf806ac_9 e s = true) :=
  confirmed_iff check_99fc2cf806ac_9 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十条（节选）　自觉践行以下行为：（一）勤勉尽责，乐于奉献；（二）公平公正，诚信从业；（三）热情周到，文明服务；（四）其他符合职业道德的行为。
列举事项的分项归属
-/
def check_99fc2cf806ac_10 : Rule :=
  ⟨"自觉践行以下行为：", .candidate, ["勤勉尽责，乐于奉献", "公平公正，诚信从业", "热情周到，文明服务", "其他符合职业道德的行为"]⟩
theorem rule_99fc2cf806ac_10 (e : Evidence) :
    confirmed check_99fc2cf806ac_10 e = true ↔ e.sameCase = true ∧ e.common check_99fc2cf806ac_10.head = .yes ∧
      (∃ s ∈ check_99fc2cf806ac_10.items, matched check_99fc2cf806ac_10 e s = true) ∧
      (requiresAll check_99fc2cf806ac_10.mode = true → ∀ s ∈ check_99fc2cf806ac_10.items, accounted check_99fc2cf806ac_10 e s = true) :=
  confirmed_iff check_99fc2cf806ac_10 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十一条（节选）　自觉践行以下行为：（一）教育和引导未成年人热爱中国共产党、热爱祖国、热爱人民、热爱中华民族；（二）孝敬父母，尊敬长辈；（三）关心爱护未成年人，教育引导其养成文明行为习惯；（四）夫妻互敬互爱，相互扶持；（五）移风易俗，文明祭扫，文明节俭操办婚丧喜庆事宜；（六）邻里之间互谦互让，守望相助，和谐友善相处；（七）其他符合家庭美德的行为。
列举事项的分项归属
-/
def check_99fc2cf806ac_11 : Rule :=
  ⟨"自觉践行以下行为：", .candidate, ["教育和引导未成年人热爱中国共产党、热爱祖国、热爱人民、热爱中华民族", "孝敬父母，尊敬长辈", "关心爱护未成年人，教育引导其养成文明行为习惯", "夫妻互敬互爱，相互扶持", "移风易俗，文明祭扫，文明节俭操办婚丧喜庆事宜", "邻里之间互谦互让，守望相助，和谐友善相处", "其他符合家庭美德的行为"]⟩
theorem rule_99fc2cf806ac_11 (e : Evidence) :
    confirmed check_99fc2cf806ac_11 e = true ↔ e.sameCase = true ∧ e.common check_99fc2cf806ac_11.head = .yes ∧
      (∃ s ∈ check_99fc2cf806ac_11.items, matched check_99fc2cf806ac_11 e s = true) ∧
      (requiresAll check_99fc2cf806ac_11.mode = true → ∀ s ∈ check_99fc2cf806ac_11.items, accounted check_99fc2cf806ac_11 e s = true) :=
  confirmed_iff check_99fc2cf806ac_11 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十二条（节选）　自觉践行以下行为：（一）遵守村规民约、居民公约，履行社会责任；（二）崇尚科学，情趣健康，文明上网；（三）养成良好阅读习惯，积极参与阅读活动；（四）理性表达诉求，依法、有序、文明处理矛盾纠纷；（五）其他符合个人品德的行为。
列举事项的分项归属
-/
def check_99fc2cf806ac_12 : Rule :=
  ⟨"自觉践行以下行为：", .candidate, ["遵守村规民约、居民公约，履行社会责任", "崇尚科学，情趣健康，文明上网", "养成良好阅读习惯，积极参与阅读活动", "理性表达诉求，依法、有序、文明处理矛盾纠纷", "其他符合个人品德的行为"]⟩
theorem rule_99fc2cf806ac_12 (e : Evidence) :
    confirmed check_99fc2cf806ac_12 e = true ↔ e.sameCase = true ∧ e.common check_99fc2cf806ac_12.head = .yes ∧
      (∃ s ∈ check_99fc2cf806ac_12.items, matched check_99fc2cf806ac_12 e s = true) ∧
      (requiresAll check_99fc2cf806ac_12.mode = true → ∀ s ∈ check_99fc2cf806ac_12.items, accounted check_99fc2cf806ac_12 e s = true) :=
  confirmed_iff check_99fc2cf806ac_12 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
