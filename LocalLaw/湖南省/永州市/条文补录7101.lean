import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第一条（节选）　为了规范乡村房屋建设管理，节约集约高效利用土地，改善人居环境，根据有关法律法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60a7b5b6846c_1 : Rule :=
  ⟨"规范乡村房屋建设管理", "节约集约高效利用土地", ["改善人居环境"], (some "根据有关法律法规的规定"), (some "结合我市实际")⟩
theorem rule_60a7b5b6846c_1 (e : Evidence) :
    review check_60a7b5b6846c_1 e = .allSupported ↔ aligned check_60a7b5b6846c_1 e :=
  allSupported_iff check_60a7b5b6846c_1 e
example : tests check_60a7b5b6846c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第一条（节选）　为规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《湖南省地方立法条例》和其他法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb2df585d2b3_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《湖南省地方立法条例》和其他法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_bb2df585d2b3_1 (e : Evidence) :
    review check_bb2df585d2b3_1 e = .allSupported ↔ aligned check_bb2df585d2b3_1 e :=
  allSupported_iff check_bb2df585d2b3_1 e
example : tests check_bb2df585d2b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第一条（节选）　为加强候鸟保护，推进生态文明建设，促进人与自然和谐共生，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_916ea3522b27_1 : Rule :=
  ⟨"加强候鸟保护", "推进生态文明建设", ["促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_916ea3522b27_1 (e : Evidence) :
    review check_916ea3522b27_1 e = .allSupported ↔ aligned check_916ea3522b27_1 e :=
  allSupported_iff check_916ea3522b27_1 e
example : tests check_916ea3522b27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第一条（节选）　为了加强公园和广场的管理与服务，保护、改善城市生态和人居环境，提高居民生活质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0707bcd21d7_1 : Rule :=
  ⟨"加强公园和广场的管理与服务", "保护、改善城市生态和人居环境", ["提高居民生活质量"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d0707bcd21d7_1 (e : Evidence) :
    review check_d0707bcd21d7_1 e = .allSupported ↔ aligned check_d0707bcd21d7_1 e :=
  allSupported_iff check_d0707bcd21d7_1 e
example : tests check_d0707bcd21d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第一条（节选）　为了加强永州市历史文化名城、名镇、名村的保护与管理，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a45f5beba1f6_1 : Rule :=
  ⟨"加强永州市历史文化名城、名镇、名村的保护与管理", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a45f5beba1f6_1 (e : Evidence) :
    review check_a45f5beba1f6_1 e = .allSupported ↔ aligned check_a45f5beba1f6_1 e :=
  allSupported_iff check_a45f5beba1f6_1 e
example : tests check_a45f5beba1f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644
原文节选
第一条（节选）　为了加强古树名木保护，维护历史文化及自然风貌，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73df2149e8f0_1 : Rule :=
  ⟨"加强古树名木保护", "维护历史文化及自然风貌", ["促进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_73df2149e8f0_1 (e : Evidence) :
    review check_73df2149e8f0_1 e = .allSupported ↔ aligned check_73df2149e8f0_1 e :=
  allSupported_iff check_73df2149e8f0_1 e
example : tests check_73df2149e8f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第一条（节选）　为了规范农贸市场建设管理，维护农贸市场秩序，促进农贸市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_24c5a6cae68f_1 : Rule :=
  ⟨"规范农贸市场建设管理", "维护农贸市场秩序", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_24c5a6cae68f_1 (e : Evidence) :
    review check_24c5a6cae68f_1 e = .allSupported ↔ aligned check_24c5a6cae68f_1 e :=
  allSupported_iff check_24c5a6cae68f_1 e
example : tests check_24c5a6cae68f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》、《湖南省城市综合管理条例》和其他有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d364b380e72_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》、《湖南省城市综合管理条例》和其他有关法律法规"), (some "结合本市实际")⟩
theorem rule_4d364b380e72_1 (e : Evidence) :
    review check_4d364b380e72_1 e = .allSupported ↔ aligned check_4d364b380e72_1 e :=
  allSupported_iff check_4d364b380e72_1 e
example : tests check_4d364b380e72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文节选
第一条（节选）　为加强森林火源管理，预防森林火灾，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_0fd0789217bb_1 : Rule :=
  ⟨"加强森林火源管理", "预防森林火灾", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_0fd0789217bb_1 (e : Evidence) :
    review check_0fd0789217bb_1 e = .allSupported ↔ aligned check_0fd0789217bb_1 e :=
  allSupported_iff check_0fd0789217bb_1 e
example : tests check_0fd0789217bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，推进生态文明建设，促进经济社会可持续发展，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5618af11904_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_e5618af11904_1 (e : Evidence) :
    review check_e5618af11904_1 e = .allSupported ↔ aligned check_e5618af11904_1 e :=
  allSupported_iff check_e5618af11904_1 e
example : tests check_e5618af11904_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第一条（节选）　为加强舜帝陵的保护和管理，传承和弘扬舜文化，根据《中华人民共和国文物保护法》《湖南省文物保护条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf17ff6df55b_1 : Rule :=
  ⟨"加强舜帝陵的保护和管理", "传承和弘扬舜文化", [], (some "根据《中华人民共和国文物保护法》《湖南省文物保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_cf17ff6df55b_1 (e : Evidence) :
    review check_cf17ff6df55b_1 e = .allSupported ↔ aligned check_cf17ff6df55b_1 e :=
  allSupported_iff check_cf17ff6df55b_1 e
example : tests check_cf17ff6df55b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
