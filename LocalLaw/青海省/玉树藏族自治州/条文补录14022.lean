import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十二条（节选）　州、县（市）人民政府应当对传统村落按照下列内容进行分类保护：（一）村域环境，包括山林景观、水体景观、田园（草原）景观等；（二）风貌格局，包括整体风貌、空间肌理、建筑群体、街巷空间、水系、场所空间等；（三）历史环境要素，包括驳岸、古渡口、古路桥涵、古塔碉楼、古树名木、溪水河道、嘛呢石刻、石阶铺地、院落墙体等；（四）建筑物、构筑物，包括历史建筑、传统建筑、传统民居和其他建筑等；（五）文物保护单位，包括文物本体及其周边环境，不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等；（六）非物质文化遗产，包括原住居民的传统生活方式、传统民风民俗、地方节庆、传统工艺、风俗礼仪、文物古迹、石刻技艺以及与其相关的实物和场所等；（七）体现民族文化、民俗文化等各个时期的历史记忆；（八）其他需要保护的内容。
按项核对办理要求
-/
def check_2523b0ec3d4b_22 : Rule :=
  ⟨"州、县（市）人民政府应当对传统村落按照下列内容进行分类保护：", .duty, ["村域环境，包括山林景观、水体景观、田园（草原）景观等", "风貌格局，包括整体风貌、空间肌理、建筑群体、街巷空间、水系、场所空间等", "历史环境要素，包括驳岸、古渡口、古路桥涵、古塔碉楼、古树名木、溪水河道、嘛呢石刻、石阶铺地、院落墙体等", "建筑物、构筑物，包括历史建筑、传统建筑、传统民居和其他建筑等", "文物保护单位，包括文物本体及其周边环境，不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等", "非物质文化遗产，包括原住居民的传统生活方式、传统民风民俗、地方节庆、传统工艺、风俗礼仪、文物古迹、石刻技艺以及与其相关的实物和场所等", "体现民族文化、民俗文化等各个时期的历史记忆", "其他需要保护的内容"]⟩
theorem rule_2523b0ec3d4b_22 (i : Nat) (e : Evidence) :
    review check_2523b0ec3d4b_22 i e = positive check_2523b0ec3d4b_22.mode ↔
    e.scope check_2523b0ec3d4b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2523b0ec3d4b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2523b0ec3d4b_22 i e
example : tests check_2523b0ec3d4b_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第五十四条（节选）　行政执法可以采取以下措施：（一）依法进入发生违法行为的场所实施现场检查，并制作检查笔录；（二）以勘验、拍照、录音、摄像等方式进行现场取证；（三）询问案件当事人、证人，并制作询问笔录；（四）查阅、调取、复印与违法行为有关的文件资料；（五）依法扣押与违法行为有关的物品；（六）法律法规规定的其他措施。
按项核对可选方式
-/
def check_925c3ed63582_54 : Rule :=
  ⟨"行政执法可以采取以下措施：", .option, ["依法进入发生违法行为的场所实施现场检查，并制作检查笔录", "以勘验、拍照、录音、摄像等方式进行现场取证", "询问案件当事人、证人，并制作询问笔录", "查阅、调取、复印与违法行为有关的文件资料", "依法扣押与违法行为有关的物品", "法律法规规定的其他措施"]⟩
theorem rule_925c3ed63582_54 (i : Nat) (e : Evidence) :
    review check_925c3ed63582_54 i e = positive check_925c3ed63582_54.mode ↔
    e.scope check_925c3ed63582_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_925c3ed63582_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_925c3ed63582_54 i e
example : tests check_925c3ed63582_54 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
