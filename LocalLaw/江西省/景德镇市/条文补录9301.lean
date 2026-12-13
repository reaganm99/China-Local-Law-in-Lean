import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第十六条（节选）　使用人可以采用下列方式使用“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识：（一）在产品本身、产品包装、产品说明书、介绍手册上标示；（二）在各类媒体的音像视频、公开发行的出版物上标示；（三）在展览会、博览会印刷的宣传资料上标示。
按项核对可选方式
-/
def check_efecfacbb795_16 : Rule :=
  ⟨"使用人可以采用下列方式使用“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识：", .option, ["在产品本身、产品包装、产品说明书、介绍手册上标示", "在各类媒体的音像视频、公开发行的出版物上标示", "在展览会、博览会印刷的宣传资料上标示"]⟩
theorem rule_efecfacbb795_16 (i : Nat) (e : Evidence) :
    review check_efecfacbb795_16 i e = positive check_efecfacbb795_16.mode ↔
    e.scope check_efecfacbb795_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efecfacbb795_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efecfacbb795_16 i e
example : tests check_efecfacbb795_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十二条（节选）　城市山体保护专项规划按照以下程序编制和审批：（一）城市山体保护专项规划由市、县（市）自然资源和规划部门依照法定程序组织编制。（二）城市山体保护专项规划草案应当予以公示，并且采取论证会、听证会等方式向社会公开征求意见。（三）城市山体保护专项规划经市、县（市）国土空间规划委员会审议后，报市、县（市）人民政府审批。（四）审批后的城市山体保护专项规划，由市、县（市）人民政府向社会公布并组织实施。
按项核对办理规定
-/
def check_01a0ac92ed24_12 : Rule :=
  ⟨"城市山体保护专项规划按照以下程序编制和审批：", .standard, ["城市山体保护专项规划由市、县（市）自然资源和规划部门依照法定程序组织编制", "城市山体保护专项规划草案应当予以公示，并且采取论证会、听证会等方式向社会公开征求意见", "城市山体保护专项规划经市、县（市）国土空间规划委员会审议后，报市、县（市）人民政府审批", "审批后的城市山体保护专项规划，由市、县（市）人民政府向社会公布并组织实施"]⟩
theorem rule_01a0ac92ed24_12 (i : Nat) (e : Evidence) :
    review check_01a0ac92ed24_12 i e = positive check_01a0ac92ed24_12.mode ↔
    e.scope check_01a0ac92ed24_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01a0ac92ed24_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_01a0ac92ed24_12 i e
example : tests check_01a0ac92ed24_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第十五条（节选）　市、县（市、区）人民政府应当采取下列措施，促进瓷业文化遗产的传承利用：（一）通过合作、科研立项、政府购买服务等方式，征集整理史料文献，挖掘遗产价值，丰富遗产内涵；（二）采用传统展示和现代科技手段，提升瓷业文化遗产阐释水平，推动遗产保护管理、传承利用数字化、信息化和智能化；（三）鼓励本市各级各类学校开展瓷业文化遗产教育、研学活动；（四）鼓励、支持单位和个人进行瓷业文化遗产研究，奖励、推广具有重要学术价值或者应用价值的研究成果；（五）鼓励、支持单位和个人开展瓷业文化遗产民俗文化活动，维护传统节庆存续环境。
按项核对办理要求
-/
def check_aead137d30ba_15 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取下列措施，促进瓷业文化遗产的传承利用：", .duty, ["通过合作、科研立项、政府购买服务等方式，征集整理史料文献，挖掘遗产价值，丰富遗产内涵", "采用传统展示和现代科技手段，提升瓷业文化遗产阐释水平，推动遗产保护管理、传承利用数字化、信息化和智能化", "鼓励本市各级各类学校开展瓷业文化遗产教育、研学活动", "鼓励、支持单位和个人进行瓷业文化遗产研究，奖励、推广具有重要学术价值或者应用价值的研究成果", "鼓励、支持单位和个人开展瓷业文化遗产民俗文化活动，维护传统节庆存续环境"]⟩
theorem rule_aead137d30ba_15 (i : Nat) (e : Evidence) :
    review check_aead137d30ba_15 i e = positive check_aead137d30ba_15.mode ↔
    e.scope check_aead137d30ba_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aead137d30ba_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aead137d30ba_15 i e
example : tests check_aead137d30ba_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十二条（节选）　下列陶瓷文化资源应当列入名录：（一）已经公布为文物保护单位，与陶瓷文化相关的老窑址、老作坊、老矿址、老里弄、老会馆、古驿道、古码头、石刻和代表性建筑等不可移动文物；（二）未核定公布为文物保护单位，但是已经登记并公布为不可移动文物，与陶瓷文化相关的老窑址、老作坊、老矿址、老里弄、老会馆、古驿道、古码头、石刻和代表性建筑等；（三）与陶瓷文化相关的重要实物、手稿、文献资料等可移动文物；（四）与陶瓷文化相关的已经列入各级非物质文化遗产名录的代表性项目，及其代表性传承人；（五）已经公布的与陶瓷文化相关的历史建筑；（六）已经公布的与陶瓷文化相关的国家工业遗产、省级工业遗产。
按项核对办理要求
-/
def check_1b8a3df69929_12 : Rule :=
  ⟨"下列陶瓷文化资源应当列入名录：", .duty, ["已经公布为文物保护单位，与陶瓷文化相关的老窑址、老作坊、老矿址、老里弄、老会馆、古驿道、古码头、石刻和代表性建筑等不可移动文物", "未核定公布为文物保护单位，但是已经登记并公布为不可移动文物，与陶瓷文化相关的老窑址、老作坊、老矿址、老里弄、老会馆、古驿道、古码头、石刻和代表性建筑等", "与陶瓷文化相关的重要实物、手稿、文献资料等可移动文物", "与陶瓷文化相关的已经列入各级非物质文化遗产名录的代表性项目，及其代表性传承人", "已经公布的与陶瓷文化相关的历史建筑", "已经公布的与陶瓷文化相关的国家工业遗产、省级工业遗产"]⟩
theorem rule_1b8a3df69929_12 (i : Nat) (e : Evidence) :
    review check_1b8a3df69929_12 i e = positive check_1b8a3df69929_12.mode ↔
    e.scope check_1b8a3df69929_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b8a3df69929_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b8a3df69929_12 i e
example : tests check_1b8a3df69929_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十五条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管委会审核，并依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_c261f9d6802e_25 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管委会审核，并依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_c261f9d6802e_25 (i : Nat) (e : Evidence) :
    review check_c261f9d6802e_25 i e = positive check_c261f9d6802e_25.mode ↔
    e.scope check_c261f9d6802e_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c261f9d6802e_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c261f9d6802e_25 i e
example : tests check_c261f9d6802e_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二十六条（节选）　在瑶里古镇内进行下列活动，应当保护其传统格局、历史风貌和历史建筑，制订保护方案，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；（三）其他影响传统格局、历史风貌或者历史建筑的活动。
按项核对办理要求
-/
def check_c261f9d6802e_26 : Rule :=
  ⟨"在瑶里古镇内进行下列活动，应当保护其传统格局、历史风貌和历史建筑，制订保护方案，并依照有关法律、法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动", "其他影响传统格局、历史风貌或者历史建筑的活动"]⟩
theorem rule_c261f9d6802e_26 (i : Nat) (e : Evidence) :
    review check_c261f9d6802e_26 i e = positive check_c261f9d6802e_26.mode ↔
    e.scope check_c261f9d6802e_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c261f9d6802e_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c261f9d6802e_26 i e
example : tests check_c261f9d6802e_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
