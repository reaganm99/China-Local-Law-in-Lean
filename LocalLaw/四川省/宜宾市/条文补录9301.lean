import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二十条（节选）　海绵城市设施的运行维护责任人按照下列规定确定：（一）市政道路与广场、停车场、公园绿地、排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责；（二）公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责；（三）通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，由合同约定的运行维护主体负责；（四）运行维护责任人不明确或者有争议的，由县级人民政府按照“谁使用、谁维护”的原则确定；（五）主体工程未完成移交的海绵城市设施，其运行维护由建设单位负责。
按项核对办理规定
-/
def check_bc812ecb41d5_20 : Rule :=
  ⟨"海绵城市设施的运行维护责任人按照下列规定确定：", .standard, ["市政道路与广场、停车场、公园绿地、排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责", "公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责", "通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，由合同约定的运行维护主体负责", "运行维护责任人不明确或者有争议的，由县级人民政府按照“谁使用、谁维护”的原则确定", "主体工程未完成移交的海绵城市设施，其运行维护由建设单位负责"]⟩
theorem rule_bc812ecb41d5_20 (i : Nat) (e : Evidence) :
    review check_bc812ecb41d5_20 i e = positive check_bc812ecb41d5_20.mode ↔
    e.scope check_bc812ecb41d5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc812ecb41d5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc812ecb41d5_20 i e
example : tests check_bc812ecb41d5_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第十三条（节选）　市人民政府应当将下列白酒历史文化资源直接列入名录，予以保护：（一）已经公布为文物保护单位，具有宜宾白酒历史文化价值的老窖池、老作坊、酿酒遗址、贮酒场所、石刻和代表性建筑等不可移动文物；（二）未确定公布为文物保护单位，但是已经登记并公布为不可移动文物，具有宜宾白酒历史文化价值的老窖池、老作坊、酿酒遗址、贮酒场所、石刻和代表性建筑等；（三）市、县级人民政府依照有关规定公布的与白酒历史文化相关的历史建筑；（四）已经公布为国家工业遗产、省级工业遗产，在宜宾白酒产业发展进程中具有较高历史、科技、社会和艺术价值的核心工业遗存；（五）历史上各时代具有宜宾白酒历史文化价值的文物藏品；（六）已经列入各级非物质文化遗产代表性名录的白酒传统酿造技艺代表性项目及其代表性传承人；（七）法律、法规规定的其他白酒历史文化资源。
按项核对办理要求
-/
def check_bfd71880517c_13 : Rule :=
  ⟨"市人民政府应当将下列白酒历史文化资源直接列入名录，予以保护：", .duty, ["已经公布为文物保护单位，具有宜宾白酒历史文化价值的老窖池、老作坊、酿酒遗址、贮酒场所、石刻和代表性建筑等不可移动文物", "未确定公布为文物保护单位，但是已经登记并公布为不可移动文物，具有宜宾白酒历史文化价值的老窖池、老作坊、酿酒遗址、贮酒场所、石刻和代表性建筑等", "市、县级人民政府依照有关规定公布的与白酒历史文化相关的历史建筑", "已经公布为国家工业遗产、省级工业遗产，在宜宾白酒产业发展进程中具有较高历史、科技、社会和艺术价值的核心工业遗存", "历史上各时代具有宜宾白酒历史文化价值的文物藏品", "已经列入各级非物质文化遗产代表性名录的白酒传统酿造技艺代表性项目及其代表性传承人", "法律、法规规定的其他白酒历史文化资源"]⟩
theorem rule_bfd71880517c_13 (i : Nat) (e : Evidence) :
    review check_bfd71880517c_13 i e = positive check_bfd71880517c_13.mode ↔
    e.scope check_bfd71880517c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd71880517c_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd71880517c_13 i e
example : tests check_bfd71880517c_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第二十条（节选）　翠屏山保护管理机构应当会同有关单位对翠屏山内自然资源和人文资源按照下列要求进行保护：（一）组织对森林植被、山形水体等生态系统信息进行记录，并采取有效措施保护生态系统；（二）建立碑碣、石刻、古建筑等文物古迹档案，并按照相关法律法规规定制定保护措施。
按项核对办理要求
-/
def check_17c773133541_20 : Rule :=
  ⟨"翠屏山保护管理机构应当会同有关单位对翠屏山内自然资源和人文资源按照下列要求进行保护：", .duty, ["组织对森林植被、山形水体等生态系统信息进行记录，并采取有效措施保护生态系统", "建立碑碣、石刻、古建筑等文物古迹档案，并按照相关法律法规规定制定保护措施"]⟩
theorem rule_17c773133541_20 (i : Nat) (e : Evidence) :
    review check_17c773133541_20 i e = positive check_17c773133541_20.mode ↔
    e.scope check_17c773133541_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17c773133541_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17c773133541_20 i e
example : tests check_17c773133541_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第七条（节选）　茶文化资源包括下列具有历史、文学、艺术、科学价值的物质文化和非物质文化资源：（一）茶园、茶厂、茶仓、茶行、茶碑、茶码头、茶马古道等建筑、史迹；（二）茶树种植和茶采摘、制作、仓储、运输、饮用等技术和工具；（三）茶歌、茶诗、茶赋、茶谚语、茶对联、茶故事、茶俗等相关文献影像资料、文学艺术作品；（四）地方茶树种质资源；（五）古茶树；（六）其他需要保护的茶文化资源。
按项核对列明范围
-/
def check_e092c89d0bea_7 : Rule :=
  ⟨"茶文化资源包括下列具有历史、文学、艺术、科学价值的物质文化和非物质文化资源：", .includeItem, ["茶园、茶厂、茶仓、茶行、茶碑、茶码头、茶马古道等建筑、史迹", "茶树种植和茶采摘、制作、仓储、运输、饮用等技术和工具", "茶歌、茶诗、茶赋、茶谚语、茶对联、茶故事、茶俗等相关文献影像资料、文学艺术作品", "地方茶树种质资源", "古茶树", "其他需要保护的茶文化资源"]⟩
theorem rule_e092c89d0bea_7 (i : Nat) (e : Evidence) :
    review check_e092c89d0bea_7 i e = positive check_e092c89d0bea_7.mode ↔
    e.scope check_e092c89d0bea_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e092c89d0bea_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e092c89d0bea_7 i e
example : tests check_e092c89d0bea_7 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
