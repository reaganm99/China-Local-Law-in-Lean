import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十一条（节选）　在准保护区内必须遵守下列规定：（一）禁止向河道管理范围内倾倒工业废渣、生活垃圾和其他废弃物。（二）禁止毒鱼、炸鱼、电鱼。
按共同前提逐项核对前两项归属
-/
def check_1194d1dd4b28_11 : Rule :=
  ⟨"在准保护区内必须遵守下列规定", .member, "禁止向河道管理范围内倾倒工业废渣、生活垃圾和其他废弃物", "禁止毒鱼、炸鱼、电鱼"⟩
theorem rule_1194d1dd4b28_11 (e : Evidence) (i : Position) :
    review check_1194d1dd4b28_11 e i = .listed ↔
    e.applies check_1194d1dd4b28_11 i (words check_1194d1dd4b28_11 i) = .yes ∧
    e.fact check_1194d1dd4b28_11 i (words check_1194d1dd4b28_11 i) = .yes :=
  positive_iff check_1194d1dd4b28_11 e i
example : tests check_1194d1dd4b28_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当根据不同区域以及行业、职业等不同群体的法律知识需求，制定并实施差异化法治宣传教育措施：（一）对农村地区、城乡结合部等区域，应当加强乡村振兴、土地管理、基层治理等方面的法治宣传教育；（二）在民族地区、革命老区和经济欠发达地区，应当完善基层法治宣传教育设施，开展铸牢中华民族共同体意识、非物质文化遗产保护、红色资源保护利用等法治宣传教育；
按共同前提逐项核对前两项归属
-/
def check_2eaf0377d442_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当根据不同区域以及行业、职业等不同群体的法律知识需求，制定并实施差异化法治宣传教育措施", .member, "对农村地区、城乡结合部等区域，应当加强乡村振兴、土地管理、基层治理等方面的法治宣传教育", "在民族地区、革命老区和经济欠发达地区，应当完善基层法治宣传教育设施，开展铸牢中华民族共同体意识、非物质文化遗产保护、红色资源保护利用等法治宣传教育"⟩
theorem rule_2eaf0377d442_10 (e : Evidence) (i : Position) :
    review check_2eaf0377d442_10 e i = .listed ↔
    e.applies check_2eaf0377d442_10 i (words check_2eaf0377d442_10 i) = .yes ∧
    e.fact check_2eaf0377d442_10 i (words check_2eaf0377d442_10 i) = .yes :=
  positive_iff check_2eaf0377d442_10 e i
example : tests check_2eaf0377d442_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十六条（节选）　企业在新建、改建和扩建项目以及产品设计、生产经营过程中，应当采取以下清洁生产措施：(一)采用无毒、无害或者低毒、低害的原料，替代毒性大、危害严重的原料;(二)采用资源利用率高、污染物产生量少的工艺和设备;
按共同前提逐项核对前两项归属
-/
def check_60933b87521f_16 : Rule :=
  ⟨"企业在新建、改建和扩建项目以及产品设计、生产经营过程中，应当采取以下清洁生产措施", .member, "采用无毒、无害或者低毒、低害的原料，替代毒性大、危害严重的原料", "采用资源利用率高、污染物产生量少的工艺和设备"⟩
theorem rule_60933b87521f_16 (e : Evidence) (i : Position) :
    review check_60933b87521f_16 e i = .listed ↔
    e.applies check_60933b87521f_16 i (words check_60933b87521f_16 i) = .yes ∧
    e.fact check_60933b87521f_16 i (words check_60933b87521f_16 i) = .yes :=
  positive_iff check_60933b87521f_16 e i
example : tests check_60933b87521f_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第九条（节选）　矿山企业对本企业的安全生产负责，并实行安全生产责任制：(一)矿长对企业安全生产工作全面负责；(二)分管安全工作的副矿长对企业安全工作具体负责，其他副矿长对其分管业务的安全生产工作负责；
按共同前提逐项核对前两项归属
-/
def check_fd41d37ee818_9 : Rule :=
  ⟨"矿山企业对本企业的安全生产负责，并实行安全生产责任制", .member, "矿长对企业安全生产工作全面负责", "分管安全工作的副矿长对企业安全工作具体负责，其他副矿长对其分管业务的安全生产工作负责"⟩
theorem rule_fd41d37ee818_9 (e : Evidence) (i : Position) :
    review check_fd41d37ee818_9 e i = .listed ↔
    e.applies check_fd41d37ee818_9 i (words check_fd41d37ee818_9 i) = .yes ∧
    e.fact check_fd41d37ee818_9 i (words check_fd41d37ee818_9 i) = .yes :=
  positive_iff check_fd41d37ee818_9 e i
example : tests check_fd41d37ee818_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十六条（节选）　县级人民政府按照以下标准划定水文监测环境保护范围并向社会公布，在保护范围边界设立地面标志：（一）水文监测河段周围环境保护范围：湘江、资水、沅江、澧水干流及其一级支流，汨罗江、新墙河沿河纵向以基本监测断面上下游各一千米，其他河流沿河纵向以基本监测断面上下游各五百米；沿河横向以水文监测过河索道两岸固定建筑物外二十米为边界，或者根据河道管理范围确定。（二）水文监测设施周围环境保护范围：以监测场地周围三十米、其他监测设施周围二十米为边界。
按共同前提逐项核对前两项归属
-/
def check_989158f71ca5_16 : Rule :=
  ⟨"县级人民政府按照以下标准划定水文监测环境保护范围并向社会公布，在保护范围边界设立地面标志", .member, "水文监测河段周围环境保护范围：湘江、资水、沅江、澧水干流及其一级支流，汨罗江、新墙河沿河纵向以基本监测断面上下游各一千米，其他河流沿河纵向以基本监测断面上下游各五百米；沿河横向以水文监测过河索道两岸固定建筑物外二十米为边界，或者根据河道管理范围确定", "水文监测设施周围环境保护范围：以监测场地周围三十米、其他监测设施周围二十米为边界"⟩
theorem rule_989158f71ca5_16 (e : Evidence) (i : Position) :
    review check_989158f71ca5_16 e i = .listed ↔
    e.applies check_989158f71ca5_16 i (words check_989158f71ca5_16 i) = .yes ∧
    e.fact check_989158f71ca5_16 i (words check_989158f71ca5_16 i) = .yes :=
  positive_iff check_989158f71ca5_16 e i
example : tests check_989158f71ca5_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十六条（节选）　涉嫌犯罪的，移送司法机关处理：（一）不及时制定实施洞庭湖保护相关规划、方案、标准的；（二）未按规定予以生态保护补偿的；
按共同前提逐项核对前两项归属
-/
def check_d5d34d1941fb_46 : Rule :=
  ⟨"涉嫌犯罪的，移送司法机关处理", .member, "不及时制定实施洞庭湖保护相关规划、方案、标准的", "未按规定予以生态保护补偿的"⟩
theorem rule_d5d34d1941fb_46 (e : Evidence) (i : Position) :
    review check_d5d34d1941fb_46 e i = .listed ↔
    e.applies check_d5d34d1941fb_46 i (words check_d5d34d1941fb_46 i) = .yes ∧
    e.fact check_d5d34d1941fb_46 i (words check_d5d34d1941fb_46 i) = .yes :=
  positive_iff check_d5d34d1941fb_46 e i
example : tests check_d5d34d1941fb_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十四条（节选）　经营者有下列情形之一，造成消费者精神损害的，应当停止侵害、恢复名誉、消除影响、赔礼道歉，并依法赔偿损失；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；构成犯罪的，依法追究刑事责任：（一）侮辱、诽谤消费者的；（二）搜查消费者的身体及其携带物品的；
按共同前提逐项核对前两项归属
-/
def check_9719d3949c56_64 : Rule :=
  ⟨"经营者有下列情形之一，造成消费者精神损害的，应当停止侵害、恢复名誉、消除影响、赔礼道歉，并依法赔偿损失；违反治安管理的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；构成犯罪的，依法追究刑事责任", .member, "侮辱、诽谤消费者的", "搜查消费者的身体及其携带物品的"⟩
theorem rule_9719d3949c56_64 (e : Evidence) (i : Position) :
    review check_9719d3949c56_64 e i = .listed ↔
    e.applies check_9719d3949c56_64 i (words check_9719d3949c56_64 i) = .yes ∧
    e.fact check_9719d3949c56_64 i (words check_9719d3949c56_64 i) = .yes :=
  positive_iff check_9719d3949c56_64 e i
example : tests check_9719d3949c56_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第十八条（节选）　小型生猪屠宰场有下列情形之一的，由县级人民政府农业农村主管部门责令整改，给予警告；拒不整改的，责令停业整顿：（一）未按照规定建立并遵守生猪进场查验登记制度、生猪产品出场记录制度的；（二）未按照规定签订、保存委托屠宰协议的；
按共同前提逐项核对前两项归属
-/
def check_05bbd60d7081_18 : Rule :=
  ⟨"小型生猪屠宰场有下列情形之一的，由县级人民政府农业农村主管部门责令整改，给予警告；拒不整改的，责令停业整顿", .member, "未按照规定建立并遵守生猪进场查验登记制度、生猪产品出场记录制度的", "未按照规定签订、保存委托屠宰协议的"⟩
theorem rule_05bbd60d7081_18 (e : Evidence) (i : Position) :
    review check_05bbd60d7081_18 e i = .listed ↔
    e.applies check_05bbd60d7081_18 i (words check_05bbd60d7081_18 i) = .yes ∧
    e.fact check_05bbd60d7081_18 i (words check_05bbd60d7081_18 i) = .yes :=
  positive_iff check_05bbd60d7081_18 e i
example : tests check_05bbd60d7081_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
