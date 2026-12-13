import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第二十四条（节选）　前期物业承接查验时，建设单位应当向物业服务企业移交物业管理用房和下列资料，并将相关资料报送物业所在地的县（区）物业管理主管部门存档：（一）规划、竣工总平面图，单体建筑、结构、设备竣工图，配套设施、人防工程、地下管网工程竣工图等竣工验收资料；（二）共用设施设备的清单及安装、使用和维护保养等技术资料、出厂资料；（三）物业质量保修文件和物业使用说明文件；（四）业主名册及业主联系方式确认书；（五）物业管理所必需的其他资料。
按项核对办理要求
-/
def check_2b54dc849111_24 : Rule :=
  ⟨"前期物业承接查验时，建设单位应当向物业服务企业移交物业管理用房和下列资料，并将相关资料报送物业所在地的县（区）物业管理主管部门存档：", .duty, ["规划、竣工总平面图，单体建筑、结构、设备竣工图，配套设施、人防工程、地下管网工程竣工图等竣工验收资料", "共用设施设备的清单及安装、使用和维护保养等技术资料、出厂资料", "物业质量保修文件和物业使用说明文件", "业主名册及业主联系方式确认书", "物业管理所必需的其他资料"]⟩
theorem rule_2b54dc849111_24 (i : Nat) (e : Evidence) :
    review check_2b54dc849111_24 i e = positive check_2b54dc849111_24.mode ↔
    e.scope check_2b54dc849111_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b54dc849111_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b54dc849111_24 i e
example : tests check_2b54dc849111_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第八条（节选）　倡导下列文明行为：（一）崇尚科学，反对封建迷信活动；（二）文明节庆，文明婚丧嫁娶，文明、安全祭祀；（三）自觉保护环境，垃圾分类投放，低碳生活、绿色出行，主动减少废弃物的产生量和排放量；（四）举止文明，遵守公共礼仪，公共场合衣着得体，轻声接打电话，不大声喧哗；（五）语言文明，不说粗话脏话；（六）饮食文明，不铺张浪费，不酗酒滋事；（七）等候服务依次排队，使用电梯先下后上；（八）乘坐公共交通工具，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座；（九）文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护旅游资源；（十）争创文明家庭，培育良好家风，夫妻恩爱，家庭和睦，敬老爱幼，邻里和谐。
按项核对政策支持
-/
def check_fa826f46ec5b_8 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["崇尚科学，反对封建迷信活动", "文明节庆，文明婚丧嫁娶，文明、安全祭祀", "自觉保护环境，垃圾分类投放，低碳生活、绿色出行，主动减少废弃物的产生量和排放量", "举止文明，遵守公共礼仪，公共场合衣着得体，轻声接打电话，不大声喧哗", "语言文明，不说粗话脏话", "饮食文明，不铺张浪费，不酗酒滋事", "等候服务依次排队，使用电梯先下后上", "乘坐公共交通工具，主动为老、弱、病、残、孕、幼和怀抱婴儿的乘客让座", "文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护旅游资源", "争创文明家庭，培育良好家风，夫妻恩爱，家庭和睦，敬老爱幼，邻里和谐"]⟩
theorem rule_fa826f46ec5b_8 (i : Nat) (e : Evidence) :
    review check_fa826f46ec5b_8 i e = positive check_fa826f46ec5b_8.mode ↔
    e.scope check_fa826f46ec5b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa826f46ec5b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa826f46ec5b_8 i e
example : tests check_fa826f46ec5b_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五条（节选）　下列事项由市人民代表大会制定地方性法规：（一）本市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；（二）涉及市人民代表大会及其常务委员会立法程序的事项；（三）法律规定由设区的市人民代表大会制定法规的其他事项；（四）依法属于本市立法权限，市人民代表大会认为应当由其制定法规的事项；（五）依法属于本市立法权限，常务委员会认为需要提请市人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_69034bfeb53f_5 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["本市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项", "涉及市人民代表大会及其常务委员会立法程序的事项", "法律规定由设区的市人民代表大会制定法规的其他事项", "依法属于本市立法权限，市人民代表大会认为应当由其制定法规的事项", "依法属于本市立法权限，常务委员会认为需要提请市人民代表大会制定法规的事项"]⟩
theorem rule_69034bfeb53f_5 (i : Nat) (e : Evidence) :
    review check_69034bfeb53f_5 i e = positive check_69034bfeb53f_5.mode ↔
    e.scope check_69034bfeb53f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69034bfeb53f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_69034bfeb53f_5 i e
example : tests check_69034bfeb53f_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第九条（节选）　门前三包责任区，按照下列规定确定：（一）临街建（构）筑物和临街其他设施的责任人，其责任区是临街建（构）筑物和临街其他设施的外立面至人行道道沿的地面；（二）临街停车场、摊点、建筑工地等场所的责任人，其责任区按照市、县（区）人民政府城市管理部门批准或者划定的范围执行。
按项核对办理规定
-/
def check_8a5e562fd23f_9 : Rule :=
  ⟨"门前三包责任区，按照下列规定确定：", .standard, ["临街建（构）筑物和临街其他设施的责任人，其责任区是临街建（构）筑物和临街其他设施的外立面至人行道道沿的地面", "临街停车场、摊点、建筑工地等场所的责任人，其责任区按照市、县（区）人民政府城市管理部门批准或者划定的范围执行"]⟩
theorem rule_8a5e562fd23f_9 (i : Nat) (e : Evidence) :
    review check_8a5e562fd23f_9 i e = positive check_8a5e562fd23f_9.mode ↔
    e.scope check_8a5e562fd23f_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8a5e562fd23f_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8a5e562fd23f_9 i e
example : tests check_8a5e562fd23f_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
