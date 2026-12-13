import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第五十七条（节选）　本条例所称城市公共供水，是指城市自来水供水单位以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水。
本法规术语与完整定义的双向比对
-/
def check_26073ceee461_57 : Rule :=
  ⟨"城市公共供水", "城市自来水供水单位以公共供水管道及其附属设施向单位和居民的生活、生产和其他各项建设提供用水"⟩
theorem rule_26073ceee461_57 (e : Review) :
    assess check_26073ceee461_57 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_26073ceee461_57.term = .yes ∧
      ((e.description check_26073ceee461_57.meaning = .yes ∧ e.usage check_26073ceee461_57.term = .no) ∨
       (e.description check_26073ceee461_57.meaning = .no ∧ e.usage check_26073ceee461_57.term = .yes)) :=
  conflict_iff check_26073ceee461_57 e
example : tests check_26073ceee461_57 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第三十二条（节选）　本条例所称水工程，是指在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括河道、堤防、水库、水闸、泵站、水电站、渡槽、沟渠、塘坝、机电井等各类工程和设施。
本法规术语与完整定义的双向比对
-/
def check_5f508ca6ec35_32 : Rule :=
  ⟨"水工程", "在江河、湖泊和地下水源上开发、利用、控制、调配和保护水资源的各类工程，包括河道、堤防、水库、水闸、泵站、水电站、渡槽、沟渠、塘坝、机电井等各类工程和设施"⟩
theorem rule_5f508ca6ec35_32 (e : Review) :
    assess check_5f508ca6ec35_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5f508ca6ec35_32.term = .yes ∧
      ((e.description check_5f508ca6ec35_32.meaning = .yes ∧ e.usage check_5f508ca6ec35_32.term = .no) ∨
       (e.description check_5f508ca6ec35_32.meaning = .no ∧ e.usage check_5f508ca6ec35_32.term = .yes)) :=
  conflict_iff check_5f508ca6ec35_32 e
example : tests check_5f508ca6ec35_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二条（节选）　本办法所称环城公园是指环城景区（含银河、西山、琥珀潭、黑池坝、环北和环东等景区）、包公园、逍遥津公园和杏花公园，其具体范围以环城公园绿线为准。
本法规术语与完整定义的双向比对
-/
def check_f0ff3d26269a_2 : Rule :=
  ⟨"环城公园", "环城景区（含银河、西山、琥珀潭、黑池坝、环北和环东等景区）、包公园、逍遥津公园和杏花公园，其具体范围以环城公园绿线为准"⟩
theorem rule_f0ff3d26269a_2 (e : Review) :
    assess check_f0ff3d26269a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f0ff3d26269a_2.term = .yes ∧
      ((e.description check_f0ff3d26269a_2.meaning = .yes ∧ e.usage check_f0ff3d26269a_2.term = .no) ∨
       (e.description check_f0ff3d26269a_2.meaning = .no ∧ e.usage check_f0ff3d26269a_2.term = .yes)) :=
  conflict_iff check_f0ff3d26269a_2 e
example : tests check_f0ff3d26269a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
