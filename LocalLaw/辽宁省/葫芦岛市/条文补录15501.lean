import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十二条（节选）　违反本条例规定的行为，《辽宁省城市供热条例》等有关法律、法规已有处罚规定的，从其规定；
明示条件分句·处理依据转引核对
-/
def check_f36863c622a0_42 : Rule :=
  ⟨"违反本条例规定的行为，《辽宁省城市供热条例》等有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_f36863c622a0_42 (e : Evidence) :
    inspectCase check_f36863c622a0_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f36863c622a0_42.situation = .yes ∧ e.responseScope check_f36863c622a0_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f36863c622a0_42.branch e = .yes ∧
    e.record check_f36863c622a0_42.branch check_f36863c622a0_42.response = .yes :=
  documented_iff check_f36863c622a0_42 e
example : tests check_f36863c622a0_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三十二条（节选）　违反本条例第二十二条第二款、第三款规定，占用道路、居民住宅小区或者公共场所搭设灵棚，抛撒纸钱或者其他杂物污染环境、影响市容，高音播放或者吹奏哀乐妨碍他人正常工作和生活，在城区内焚烧冥币、纸钱等丧葬用品的，由民政、住房和城乡建设、工商（市场监管）、环境保护、公安、民族宗教等部门依据有关法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2973d5493536_32 : Rule :=
  ⟨"违反本条例第二十二条第二款、第三款规定，占用道路、居民住宅小区或者公共场所搭设灵棚，抛撒纸钱或者其他杂物污染环境、影响市容，高音播放或者吹奏哀乐妨碍他人正常工作和生活，在城区内焚烧冥币、纸钱等丧葬用品的", "由民政、住房和城乡建设、工商（市场监管）、环境保护、公安、民族宗教等部门依据有关法律、法规予以处罚", .impose⟩
theorem rule_2973d5493536_32 (e : Evidence) :
    inspectCase check_2973d5493536_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2973d5493536_32.situation = .yes ∧ e.responseScope check_2973d5493536_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2973d5493536_32.branch e = .yes ∧
    e.record check_2973d5493536_32.branch check_2973d5493536_32.response = .yes :=
  documented_iff check_2973d5493536_32 e
example : tests check_2973d5493536_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
