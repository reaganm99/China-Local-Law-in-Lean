import Std

/- 《北京市宗教事务条例》
国家库镜像公布日 2020-07-30，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市宗教事务条例»

/- 原文 · 第四十六条
第四十六条　违反本条例第二十六条、第三十三条规定，有下列情形之一的，由宗教事务部门予以警告，责令改正或者停止活动，可以并处二千元以上一万元以下罚款；有违法所得、非法财物的，予以没收；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）在寺观教堂外修建大型露天宗教造像以外的其他露天宗教造像的；
（二）在宗教活动场所以外的公共场所设置宗教设施的；
（三）在宗教活动场所、宗教院校、指定的临时活动地点以外的公共场所、办公场所、生产经营场所传教的。
违反本条例第二十六条规定，在寺观教堂外修建大型露天宗教造像的，按照《宗教事务条例》的规定处理。
-/

/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 199999, amount46 1 200000, amount46 1 1000000, amount46 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　违反本条例第三十四条第二款规定，以举办夏（冬）令营、研学旅行等方式传教或者开展宗教方面的教育培训活动的，由宗教事务部门会同有关部门责令停止活动，可以并处五万元以上二十万元以下罚款；有违法所得、非法财物的，予以没收；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 20000000, amount47 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市宗教事务条例»
